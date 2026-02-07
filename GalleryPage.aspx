<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="GalleryPage.aspx.cs" Inherits="EventManagement_Project.GalleryPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
  body {
            background-color: #f5f7fa;
            font-family: 'Segoe UI', sans-serif;
        }

        #container {
            padding: 60px 0;
        }

        .gallery-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .gallery-header h1 {
            color: #343a40;
            font-size: 2.8rem;
            font-weight: bold;
        }

        .row-container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 40px;
        }

        .item {
            background-color: #fff;
            border-radius: 12px;
            overflow: hidden;
            width: 550px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

        .item:hover {
            transform: translateY(-10px);
        }

        .item .image-box {
            height: 350px;
            background-size: cover;
            background-position: center;
        }

        .item .info-box {
            padding: 30px;
        }

        .info-box h5 {
            font-size: 1.8rem;
            color: #007bff;
            margin-bottom: 15px;
        }

        .info-box p {
            font-size: 1rem;
            color: #6c757d;
        }

        .info-box span {
            color: #e74c3c;
            font-weight: bold;
        }

        .quote {
            margin-top: 20px;
            font-style: italic;
            color: #f39c12;
        }
    </style>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div id="container">
        <div class="gallery-header">
            <h1>Our Memorable Events</h1>
            <p>Creating unforgettable moments for every occasion</p>
        </div>

        <div class="row-container">
            <div class="item">
                <div class="image-box" style="background-image:url('Images/gal6.jpg');"></div>
                <div class="info-box">
                    <h5>Get Together Function</h5>
                    <p>Shivaji University, Kolhapur - 2012 <span>Computer Science batch</span> reunited after 10 years for a memorable evening of laughter and joy.</p>
                    <p class="quote">"A reunion is a time capsule of memories!"</p>
                </div>
            </div>

            <div class="item">
                <div class="image-box" style="background-image:url('Images/gal3.jpg');"></div>
                <div class="info-box">
                    <h5>Wedding Function</h5>
                    <p>A grand wedding ceremony of the <span>Mohite & Bhosale families</span>, creating memories to last a lifetime with beautiful traditions and joy.</p>
                    <p class="quote">"Every love story deserves a fairy tale wedding."</p>
                </div>
            </div>

            <div class="item">
                <div class="image-box" style="background-image:url('Images/gal1.jpg');"></div>
                <div class="info-box">
                    <h5>Anniversary Function</h5>
                    <p>Celebrating the 30th wedding anniversary of <span>Mr. and Mrs. Kelkar</span> from Sangli. A milestone worth cherishing, filled with love and laughter.</p>
                    <p class="quote">"A successful marriage is built on countless beautiful memories."</p>
                </div>
            </div>

            <div class="item">
                <div class="image-box" style="background-image:url('Images/gal2.jpg');"></div>
                <div class="info-box">
                    <h5>Birthday Party</h5>
                    <p>A vibrant 4th birthday celebration of <span>Harsh Satpute</span> from Satara, filled with laughter, games, and joy for the little one and his family.</p>
                    <p class="quote">"A birthday is a new beginning, a fresh start for joy!"</p>
                </div>
            </div>
             <div class="item">
                <div class="image-box" style="background-image:url('Images/gal5.jpg');"></div>
                <div class="info-box">
                    <h5>Corporate Event</h5>
                    <p><span>XYZ Corporation</span> hosted an annual corporate meet at Pune. Networking, collaboration, and celebrations made it a day to remember.</p>
                    <p class="quote">"Teamwork makes the dream work!"</p>
                </div>
            </div>

            <div class="item">
                <div class="image-box" style="background-image:url('Images/imgs34.jpg');" ></div> 
                <div class="info-box">
                    <h5>Engagement Ceremony</h5>
                    <p>The beautiful engagement ceremony of <span>Neha & Rajesh</span> was filled with joy and promises of togetherness forever.</p>
                    <p class="quote">"A journey of forever begins with a ring."</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
