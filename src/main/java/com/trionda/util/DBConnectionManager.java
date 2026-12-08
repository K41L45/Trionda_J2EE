package com.trionda.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * SINGLETON PATTERN
 * Menjamin hanya ada SATU instance DBConnectionManager
 * di seluruh siklus hidup aplikasi.
 *
 * Kenapa Singleton di sini?
 * - Koneksi database itu mahal (butuh waktu & resource)
 * - Kalau setiap DAO buat koneksi sendiri = boros & tidak terkontrol
 * - Singleton memastikan satu titik akses terpusat ke database
 */
public class DBConnectionManager {

    // SINGLETON: satu-satunya instance, disimpan sebagai
    // static field — hidup selama aplikasi berjalan
    private static DBConnectionManager instance;

    // Konfigurasi koneksi database
    private String url;
    private String username;
    private String password;
    private String driver;

    // PRIVATE CONSTRUCTOR
    // Tidak boleh ada yang buat objek ini dengan "new"
    // dari luar class ini
    private DBConnectionManager() {
        loadProperties();
    }

    // getInstance() — satu-satunya pintu masuk
    // Thread-safe dengan synchronized
    public static synchronized DBConnectionManager getInstance() {
        if (instance == null) {
            instance = new DBConnectionManager();
        }
        return instance;
    }

    // -------------------------------------------------------
    // Baca konfigurasi dari environment atau db.properties lokal
    // -------------------------------------------------------
    private void loadProperties() {
        String envUrl = System.getenv("TRIONDA_DB_URL");
        String envUsername = System.getenv("TRIONDA_DB_USERNAME");
        String envPassword = System.getenv("TRIONDA_DB_PASSWORD");

        if (envUrl != null || envUsername != null || envPassword != null) {
            if (envUrl == null || envUrl.isBlank()
                    || envUsername == null || envUsername.isBlank()
                    || envPassword == null) {
                throw new IllegalStateException(
                        "Set TRIONDA_DB_URL, TRIONDA_DB_USERNAME, and TRIONDA_DB_PASSWORD together.");
            }
            url = envUrl;
            username = envUsername;
            password = envPassword;
            driver = "com.mysql.cj.jdbc.Driver";
        } else {
            Properties props = new Properties();
            try (InputStream input = getClass().getClassLoader().getResourceAsStream("db.properties")) {
                if (input == null) {
                    throw new IllegalStateException(
                            "Set the TRIONDA_DB environment variables or provide a local db.properties.");
                }
                props.load(input);
            } catch (IOException e) {
                throw new IllegalStateException("Could not read db.properties.", e);
            }

            url = props.getProperty("db.url");
            username = props.getProperty("db.username");
            password = props.getProperty("db.password");
            driver = props.getProperty("db.driver");
        }

        try {
            Class.forName(driver);
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("JDBC driver not found.", e);
        }
    }

    // -------------------------------------------------------
    // getConnection() — dipanggil oleh setiap DAO
    // Membuka koneksi JDBC baru tiap kali dipanggil
    // -------------------------------------------------------
    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, username, password);
    }
}