import mongoose from "mongoose";

function connectToDB() {
  mongoose
    .connect(process.env.DB_CONNECT)
    .then(() => {
      console.log("server is connected to DB");
    })
    .catch((err) => {
      console.error("Error connecting to DB:", err.message);
      process.exit(1);
    });
}

export default connectToDB;
