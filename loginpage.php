<?php
$insert=false;
if(isset($_POST['Email'])){
    $server="localhost";
    $username="root";
    $password="Bhavi@28";
    $con=mysqli_connect($server,$username,$password);
    if(!$con){
        die("connection to this database failed due to" . mysqli_connect_error());
    }
    $Email=$_POST['Email'];
    $Password=$_POST['Password'];
    $sql="INSERT INTO `mydb`.`user` (`Email`,`Password`)VALUES
    ('$Email','$Password');";
    if($con->query($sql) == true){

    }
    
    $con->close();
}

?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" 
          content="width=device-width, 
                   initial-scale=1,
                   shrink-to-fit=no" />
    <link rel="stylesheet" 
          href=
"https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" />
    <title>Login Form</title>
<script type="text/javascript" src="https://gc.kis.v2.scr.kaspersky-labs.com/FD126C42-EBFA-4E12-B309-BB3FDD723AC1/main.js?attr=7vJcrniZI797NDtkTlyRPund-36HZ0dYAKjs-hpCTh5j3CjCl-FoU4NtgOjAZzl1ym8pNd1Rmhv6PXr0HNzMQDuvAmBtdDbHeNGhIkymN2YGSEBXwtYEGIcP82_Nps_M4OoOju7gca7efs3rAi3ui6IuNs9irRpjAx4E4C_RaspbMHGhTq4G5GUK2ZSUDy7Acxb-sABK4Oezk-N-R24Il5hA01DP_he957imEH7t_dXvqh-CSlJVLeaebdDWJac18lMfSPFrh6uNfnDmjXdvR3w-3ZYlgdqZoFPu-BA62mf2yiClB5Rnp-1BtreNRGipnhGD-0-mPsfdP-OI4z6tMbl2htzfoIjL8bCltt09k3EHNrcsFV4o3cSj3fBQQdx0aPC0XUoHJcTbZb3FSyo4XxQJWTyzd60f_X7gbWzvBKfFrH63GH_eGxCcfU_9dFndcsRBLxyEYRvAauDkLxd-scG-PHYmqq3JfbD1HWxOQrC8FFPCaIz_2aI7MVmw-8HXYwRM5bepFpbGyDyaU5vMeppYOPzMJc2oeBpNZHszNOEMSbXqeY_FwO7AakjcUPHqFukkMX0EwfSeCJzAbSt1ZM_O8YtFg7BEh3-XTCNRQphKhf8lze7luRUZ45IqavPQq2SjNAuUG2lx4l4wN_LRqdGJbXJT-_XgbEMhyQX281i_RK4Iqs8ThZvQJXnXJRtVz8QkLTHk3Wc3tJv328Qu1pGkmvZ9S0a49dzNdQtWl439xATTm0p_l43zGMLTbHj8X1TH4rqaAShrtMdc6k_UyZ92DnhVOgeY68a2cpWBZrIgRr2nzxM8obgyk48ieTrXXzz1Mh00HuiidqkBX6V1GakYyNexgaOjzZy0QZfaiQ-h-1HGz6Ea55C5x2Fr9t4BGeyv1x87rT-nlhv7H4-jJvrEiEfEN5Mhz2tYVHfUtuG0amL0MNY4I6cU93YLyyPdDtqqoPbgHF3VBJKVGjgzVgZFlyzTrq4pTsI9R8BY70WdcsvRb3WoL4eZz2ztBgR4SU_ZNYX0VNkQgfLawvWzBo6gyLb2fk1Y2IbFshUTGzUe2fTu3pUcyTDFYvjwN_s7MvImarqV3wcnIjdwaPZ_WJqN8UTZU474EgQpGmwx6CM-4b1fI84vqp31AUNpoN1Fnj12SeZ72Mp3SO7LCmdkpgBeXXAQP6OZ8VZkj2466uHYJWYhtweRDZxedizuul6NDnuaPAam9PmRjkcl7TsiVR7PbFxZFl33BG_ytBTxe1_XfYb5fgvzUAsU1Be4ifhh5eELjpIEaxUk6Dqld5CHrJwnaiw_Znpif0Q1k9mNad-yyObyDRUAz1_fAPD955VeaJaMARFwzjeHERKkRcpzJUgrce2v6xXQMAFs7lyXzOOrNr3IhTbEnSpGgsNEGGCtrr2eyvwzDbyzRoYh6P1Id3M6SaLDz5eZhbpNmr4_AAMd-wu8HsKU37RhTn_3w2fN8sy0-A85uX30KXZ1pfXtEF-PO7_rWeH_oC765g1Ah1OPJ81titZv2qbQznGwPiZS4ASC9LjEJiRRvWyj-FXwKaMTvuZx2xrRn-9_IIQ18HkNq9H_1P7cFWvD4u1avB7On8yqOPQ3WfwIHE8m4J5_EI9aHBae7RZ4vr8DpNJAzaW6QHIPwcChq9jUYUFvpDcIvx19U280jiLB2qDnOVkS4Q" nonce="a487e77c52b6164b89af4a20cd7e1fb0" charset="UTF-8"></script></head>

<body>
    <h1 class="text-success text-center">
        Home Genie
    </h1>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-body">

                        <form id="registrationForm" action="loginpage.php" method="POST">
                            <div class="form-group">
                                <label for="email">
                                    Email
                                </label>
                                <input type="email" 
                                       class="form-control" 
                                       id="email" 
                                       placeholder="Email" required />
                            </div>
                            <div class="form-group">
                                <label for="password">
                                    Password
                                </label>
                                <input type="password" 
                                       class="form-control" 
                                       id="password" 
                                       placeholder="Password"
                                    required />
                            </div>
                            
                                <button class="btn btn-danger" formaction="index.html">
                                    Login
                                </button>
                        </form>
                        <p class="mt-3">
                            Not registered?
                            <a href="signuppage.html">Create an
                                account</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>

</html>
