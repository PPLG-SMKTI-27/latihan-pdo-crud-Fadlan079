<?php
require_once "Customer.php";

$customer = new Customer();

// $customer->Insertcustomer("Farrel", "SIM B1", "jl.juanda", "08923387436");

$data = $customer->Selectcustomer();
foreach ($data as $row) {
    echo $row['id_customer'] . $row['nama'] . $row['sim'] . $row['alamat'] . $row['telepon'];
}

// $customer->Updatecustomer(8, "bambang", "SIM B2", "jl.raya", "0801824543");

// $customer->Deletecustomer(7);
?>