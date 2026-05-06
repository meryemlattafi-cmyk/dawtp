function Validation_infos(){

var nom = document.getElementById("nom").value.trim();
var prenom = document.getElementById("prenom").value.trim();
var age = parseInt(document.getElementById("age").value);
var phone = document.getElementById("phone").value.trim();
var address = document.getElementById("address").value.trim();
var password = document.getElementById("password").value;
var confirm = document.getElementById("confirm").value;

if(nom=="" || prenom=="" || address=="" || phone=="" || password=="" || confirm==""){
  alert("Fill all fields");
  return false;
}

if(age<17 || age>100){
  alert("Invalid age");
  return false;
}

if(!/^\d{9,}$/.test(phone)){
  alert("Invalid phone number");
  return false;
}

if(password.length<8){
  alert("Password too short");
  return false;
}

if(password!=confirm){
  alert("Passwords do not match");
  return false;
}

alert("Account created successfully");
return true;

}

function Validation_order(){

var quantity = document.getElementById("quantity").value;

var color= document.querySelector('input[name="color"]:checked');

if(color == null){
alert("Please select a color");
return false;
}

alert("Quantity: " + quantity);
alert("Color: " + color.value);

alert("Order confirmed!");
return true;

}
function Validation_login() {
    let email = document.getElementById("email").value;
    let password = document.getElementById("password").value;

    if (email === "" && password === "") {
        alert("Email and Password are empty");
        return false;
    }

    if (email === "") {
        alert("Please enter your Email");
        return false;
    }

    if (password === "") {
        alert("Please enter your Password");
        return false;
    }
    if(email !== " " && password !==" "){
        alert("login succesful")
    }

    return true;
}