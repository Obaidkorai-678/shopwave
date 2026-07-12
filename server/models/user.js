const mongoose = require('mongoose');

const userSchema = mongoose.Schema({
    name: {
        required: true,
        type: String,
        trim: true,
    },
    email: {
        required: true,
        type: String,
        trim: true,
        validate: {
            validator: (value) => {
                const re =
                    /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@(([^<>()[\]\\.,;:\s@"]+\.)+[^<>()[\]\\.,;:\s@"]{2,})$/i;
                return re.test(value);
            },
            message: 'Please enter a valid email address',
        },
    },
 password: {
  type: String,
  required: true,
  validate: {
    validator: (value) => value.length > 6,
    message: 'Please enter a strong password (at least 7 characters).',
  },
},
    address:{
        type: String,
        default:'',
    },
    type:{
        type: String,
        default:'user',
    },
// cart
});

const User = mongoose.model("User",userSchema);
module.exports = User;