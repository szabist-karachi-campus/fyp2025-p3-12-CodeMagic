const router = require("express").Router();
const UserController = require("../controller/user.controller");

const client = require("../config/db");

const { connection } = require("mongoose");
const UserModel = require("../model/user.model");


router.post("/register",UserController.register);

router.post("/add",UserController.add);

router.post("/login",UserController.login);

router.post("/forgotPassword",UserController.forgotPassword);
router.post("/newName",UserController.newName);

router.get('/getUserData',UserController.getUserData);
router.get('/getUserData1',UserController.getUserData1);
router.get('/getAll', UserController.getAll);


router.post('/deleteUserData',UserController.deleteUserData);

//router.post('/updateStreak',UserController.updateStreak);
router.post('/updateStreak',UserController.getAndUpdateStreak);

router.get('/getStreak',UserController.getStreak);

router.post("/otp-login",otpController.otpLogin);
router.post("/otp-verify",otpController.verifyOTP);

// router.post("/send-otp", UserController.sendOtp);
// router.post("/verify-otp", UserController.verifyOtp);

// router.post('/saveScore', async (req, res) => {
//   try {
//     const { _id, quiz1 } = req.body;

//     const newScore = new UserModel({
//       _id,
      
//       quiz1
//     });

//     await newScore.save();
//     res.status(200).send('Score saved');
//   } catch (err) {
//     console.error(err);
//     res.status(500).send('Error saving score');
//   }
// });

//router.post('/saveScore', UserController.saveScore);
router.post('/saveScore', async (req, res) => {
  try {
    const { _id, quiz1 } = req.body;

    const updatedUser = await UserModel.findByIdAndUpdate(
      _id,
      { quiz1 },
      { new: true } // Return the updated document
    );
    //await updatedUser.save();
    // Update quiz1
    updatedUser.quiz1 = quiz1;

    // Recalculate final score manually
    updatedUser.finalScore = (updatedUser.quiz1 || 0) + (updatedUser.quiz2 || 0) + (updatedUser.project || 0);

    await updatedUser.save(); // Triggers

    if (!updatedUser) {
      return res.status(404).send('User not found');
    }

    res.status(200).send('Score saved');
  } catch (err) {
    console.error('Saving error:', err.message);
    res.status(500).send('Error saving score');
  }
});

router.post('/saveScore1', async (req, res) => {
  try {
    const { _id, quiz2 } = req.body;

    const updatedUser = await UserModel.findByIdAndUpdate(
      _id,
      { quiz2 },
      { new: true } // Return the updated document
    );
    //await updatedUser.save();
    // Update quiz1
    updatedUser.quiz2 = quiz2;

    // Recalculate final score manually
    updatedUser.finalScore = (updatedUser.quiz1 || 0) + (updatedUser.quiz2 || 0) + (updatedUser.project || 0);

    await updatedUser.save(); // Triggers

    if (!updatedUser) {
      return res.status(404).send('User not found');
    }

    res.status(200).send('Score saved');
  } catch (err) {
    console.error('Saving error:', err.message);
    res.status(500).send('Error saving score');
  }
});


router.post('/saveProject', async (req, res) => {
  try {
    const { _id, project } = req.body;

    const updatedUser = await UserModel.findByIdAndUpdate(
      _id,
      { project },
      { new: true } // Return the updated document
    );
    //await updatedUser.save();
    // Update quiz1
    updatedUser.project = project;

    // Recalculate final score manually
    updatedUser.finalScore = (updatedUser.quiz1 || 0) + (updatedUser.quiz2 || 0) + (updatedUser.project || 0);

    await updatedUser.save(); // Triggers

    if (!updatedUser) {
      return res.status(404).send('User not found');
    }

    res.status(200).send('Score saved');
  } catch (err) {
    console.error('Saving error:', err.message);
    res.status(500).send('Error saving score');
  }
});



  
  module.exports = router;