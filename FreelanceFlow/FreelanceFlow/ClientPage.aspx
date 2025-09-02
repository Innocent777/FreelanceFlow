<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClientPage.aspx.cs" Inherits="FreelanceFlow.ClientPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Find Freelancers - FreelanceFlow</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; margin:0; }
        header { background-color:#1e3932; color:white; padding:15px 30px; font-size:22px; font-weight:bold; display:flex; justify-content:space-between; align-items:center;}
        .container { display:flex; padding:20px; }
        .main-section { flex:3; background:white; padding:20px; margin-right:20px; border-radius:10px; box-shadow:0 3px 8px rgba(0,0,0,0.1); }
        .sidebar { flex:1; background:white; padding:20px; border-radius:10px; box-shadow:0 3px 8px rgba(0,0,0,0.1); }
        .search-box { display:flex; margin-bottom:20px; }
        .search-box input[type="text"] { flex:1; padding:10px; border:1px solid #ccc; border-radius:6px 0 0 6px; }
        .search-box button { padding:10px 15px; background-color:#1e3932; border:none; color:white; border-radius:0 6px 6px 0; cursor:pointer; }
        .freelancer-card { border-bottom:1px solid #eee; padding:15px 0; display:flex; align-items:center; justify-content:space-between; }
        .icon { font-size:40px; margin-right:15px; }
        .freelancer-details { flex:1; }
        .freelancer-details h3 { margin:0; color:#1e3932; }
        .freelancer-details p { margin:5px 0 0; color:#555; }
        .stars { display:flex; gap:2px; cursor:pointer; }
        .star { font-size:18px; color:#ccc; }
        .star.selected { color:#FFD700; }
    </style>
    <script type="text/javascript">
        function selectStar(cardId, starIndex) {
            var stars = document.querySelectorAll('#' + cardId + ' .star');
            stars.forEach((s, i) => { if (i <= starIndex) s.classList.add('selected'); else s.classList.remove('selected'); });
            document.getElementById(cardId + '_rating').value = starIndex + 1;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            Find Freelancers
            <asp:HyperLink ID="lnkBack" runat="server" NavigateUrl="Dashboard.aspx" ForeColor="White">Back</asp:HyperLink>
        </header>

        <div class="container">
            <!-- Main Section -->
            <div class="main-section">
                <div class="search-box">
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by skill..." />
                    <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="BtnSearch_Click" />
                </div>

                <asp:Repeater ID="rptFreelancers" runat="server" OnItemCommand="RptFreelancers_ItemCommand">
                    <ItemTemplate>
                        <div class="freelancer-card" id="card_<%# Eval("FreelanceID") %>">
                            <div class="icon">👤</div>
                            <div class="freelancer-details">
                                <h3><%# Eval("Name") %> <%# Eval("Surname") %></h3>
                                <!-- ✅ FIX: changed Skills -> Skill -->
                                <p><strong>Skill:</strong> <%# Eval("Skill") %></p>
                                <p><strong>Avg Rating:</strong> <%# Eval("AverageRating") %> / 5</p>
                            </div>
                            <div>
                                <asp:HiddenField ID="hfRating" runat="server" ClientIDMode="Static" Value="0" />
                                <div class="stars">
                                    <span class="star" onclick="selectStar('card_<%# Eval("FreelanceID") %>',0)">&#9733;</span>
                                    <span class="star" onclick="selectStar('card_<%# Eval("FreelanceID") %>',1)">&#9733;</span>
                                    <span class="star" onclick="selectStar('card_<%# Eval("FreelanceID") %>',2)">&#9733;</span>
                                    <span class="star" onclick="selectStar('card_<%# Eval("FreelanceID") %>',3)">&#9733;</span>
                                    <span class="star" onclick="selectStar('card_<%# Eval("FreelanceID") %>',4)">&#9733;</span>
                                </div>
                                <asp:Button ID="btnRate" runat="server" Text="Submit Rating" CommandArgument='<%# Eval("FreelanceID") %>' CommandName="Rate" CssClass="btn-option" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Sidebar -->
            <div class="sidebar">
                <h3>Featured Freelancers</h3>
                <asp:Repeater ID="rptFeatured" runat="server">
                    <ItemTemplate>
                        <div class="featured-card">
                            <div class="icon">👤</div>
                            <div>
                                <strong><%# Eval("Name") %></strong><br />
                                <!-- ✅ FIX: changed Skills -> Skill -->
                                <small><%# Eval("Skill") %></small><br />
                                <small>Avg Rating: <%# Eval("AverageRating") %> / 5</small>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
</body>
</html>
