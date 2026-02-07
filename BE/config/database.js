const { Sequelize } = require("sequelize");

//
const sequelize = new Sequelize("web", "root", "12345", {
  host: "localhost",
  dialect: "mysql",
  logging: false,
  define: {
    charset: "utf8",
    collate: "utf8_general_ci",
    timestamps: true,
  },
});

module.exports = sequelize;
