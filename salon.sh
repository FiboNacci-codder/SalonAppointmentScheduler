#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t --no-align -c"

MAIN_MENU(){
  echo -e "\n~~~~~ My Auto Workshop ~~~~~\n"
  echo "Pick a service"
  echo -e "\n1) Oil Change\n2) Brake Inspection\n3) Engine Diagnostics\n4) Exit"
  read SERVICE_ID_SELECTED
  case $SERVICE_ID_SELECTED in
    1) OIL_CHANGE ;;
    2) BRAKE_INSPECTION ;;
    3) ENGINE_DIAGNOSTICS ;;
    4) EXIT ;;
    *) MAIN_MENU ;;
  esac
}

OIL_CHANGE(){
  echo -e "\nInsert your phone number"
  read CUSTOMER_PHONE
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_NAME ]]
  then
    # Read customer name
    echo "Insert your name: "
    read CUSTOMER_NAME
    # Add customer's name
    INSERT_CUSTOMER_NAME=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
  fi
  echo -e "Well, sir $CUSTOMER_NAME\nHow long will service take?"
  read SERVICE_TIME
  # Get service_name
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")
  # Get customer_id
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  # Insert appointment
  INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
  # Mensage
  echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
}

BRAKE_INSPECTION(){
  echo -e "\nInsert your phone number"
  read CUSTOMER_PHONE
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_NAME ]]
  then
    # Read customer name
    echo "Insert your name: "
    read CUSTOMER_NAME
    # Add customer's name
    INSERT_CUSTOMER_NAME=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
  fi
  echo -e "Well, sir $CUSTOMER_NAME\nHow long will service take?"
  read SERVICE_TIME
  # Get service_name
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")
  # Get customer_id
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  # Insert appointment
  INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, 2, '$SERVICE_TIME')")
  # Mensage
  echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
}

ENGINE_DIAGNOSTICS(){
  echo -e "\nInsert your phone number"
  read CUSTOMER_PHONE
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  if [[ -z $CUSTOMER_NAME ]]
  then
    # Read customer name
    echo "Insert your name: "
    read CUSTOMER_NAME
    # Add customer's name
    INSERT_CUSTOMER_NAME=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
  fi
  echo -e "Well, sir $CUSTOMER_NAME\nHow long will service take?"
  read SERVICE_TIME
  # Get service_name
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")
  # Get customer_id
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  # Insert appointment
  INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, 3, '$SERVICE_TIME')")
  # Mensage
  echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
}

EXIT(){
  echo "Thank you"
}

MAIN_MENU



