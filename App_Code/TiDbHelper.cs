using System;
using System.Configuration;
using MySqlConnector;

/// <summary>
/// Helper for TiDB Cloud (MySQL-compatible) connections using MySqlConnector.
/// </summary>
public class TiDbHelper
{
    /// <summary>
    /// Opens a connection to the configured TiDB Cloud database and returns the table count.
    /// </summary>
    public string TestTiDbConnection()
    {
        ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings["B2C_PortalConn"];
        if (settings == null || string.IsNullOrWhiteSpace(settings.ConnectionString))
        {
            throw new ConfigurationErrorsException("Connection string 'B2C_PortalConn' was not found in Web.config.");
        }

        string connStr = settings.ConnectionString;

        using (var conn = new MySqlConnection(connStr))
        {
            conn.Open();
            using (var cmd = new MySqlCommand("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE();", conn))
            {
                int tableCount = Convert.ToInt32(cmd.ExecuteScalar());
                return string.Format("Connected to '{0}' successfully. Tables found: {1}", conn.Database, tableCount);
            }
        }
    }
}
