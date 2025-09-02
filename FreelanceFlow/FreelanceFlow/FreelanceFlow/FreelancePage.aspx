<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="FreelanceFlow.Profile" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Leeh Hleh - Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f3f4f6;
            color: #1a1a1a;
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            transition: background-color 0.3s ease;
        }

        .container {
            display: flex;
            justify-content: center;
            gap: 20px;
            max-width: 1400px;
            margin: 0 auto;
            flex-wrap: wrap;
        }

        /* Ad Columns */
        .ad-column {
            flex: 1;
            min-width: 250px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
            padding: 20px;
            font-size: 14px;
        }

        .ad-column h3 {
            color: #006600;
            margin-top: 0;
            font-size: 18px;
            border-bottom: 1px solid #eee;
            padding-bottom: 8px;
        }

        .job-ad {
            margin-bottom: 18px;
            padding-bottom: 12px;
            border-bottom: 1px dashed #ccc;
        }

        .job-ad:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .job-title {
            font-weight: 600;
            color: #1a1a1a;
        }

        .company {
            font-size: 13px;
            color: #555;
            margin: 4px 0;
        }

        .location {
            font-size: 12px;
            color: #777;
        }

        .apply-btn {
            display: inline-block;
            margin-top: 6px;
            padding: 6px 12px;
            background-color: #006600;
            color: white;
            font-size: 13px;
            border-radius: 6px;
            text-decoration: none;
            cursor: pointer;
        }

        .apply-btn:hover {
            background-color: #004d00;
        }

        /* Profile Card */
        .profile-card {
            flex: 2;
            max-width: 500px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.12);
            overflow: hidden;
        }

        .header {
            text-align: center;
            padding: 40px 20px 20px;
        }

        .profile-image {
            width: 140px;
            height: 140px;
            border-radius: 50%;
            border: 3px solid #000;
            background-color: #e8f5e8;
            margin: 0 auto 16px;
            overflow: hidden;
        }

        .profile-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .name {
            font-size: 28px;
            font-weight: 700;
            color: #1a1a1a;
            margin: 10px 0;
        }

        .edit-button {
            display: block;
            width: 160px;
            margin: 15px auto;
            padding: 10px 0;
            background-color: #006600;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .edit-button:hover {
            background-color: #004d00;
        }

        .tabs {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin: 20px 0;
            border-bottom: 1px solid #ddd;
        }

        .tab {
            padding: 10px 5px;
            color: #555;
            cursor: pointer;
        }

        .tab.active {
            color: #006600;
            border-bottom: 2px solid #006600;
        }

        .bio-section {
            padding: 20px;
            line-height: 1.8;
        }

        .bio-item {
            display: flex;
            align-items: center;
            margin-bottom: 12px;
            font-size: 15px;
        }

        .bio-item svg {
            width: 18px;
            height: 18px;
            fill: #006600;
            margin-right: 8px;
        }

        .bio-text {
            font-weight: 500;
        }

        .see-more {
            text-align: center;
            margin-top: 15px;
            color: #0066cc;
            text-decoration: underline;
            font-size: 14px;
            cursor: pointer;
        }

        .dark-mode-toggle {
            position: fixed;
            top: 20px;
            right: 20px;
            background: #333;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            z-index: 100;
        }

        .footer {
            text-align: center;
            padding: 15px;
            font-size: 13px;
            color: #777;
            border-top: 1px solid #eee;
        }

        /* Responsive */
        @@media (max-width: 900px) {
            .container {
                flex-direction: column;
            }
            .ad-column {
                min-width: auto;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Dark Mode Toggle -->
        <button type="button" class="dark-mode-toggle" onclick="toggleDarkMode()">🌙 Dark Mode</button>

        <!-- Main Layout: Left Ad | Profile | Right Ad -->
        <div class="container">
            <!-- LEFT JOB AD -->
            <div class="ad-column">
                <h3>💼 Featured Jobs</h3>
                <div class="job-ad">
                    <div class="job-title">Software Developer</div>
                    <div class="company">TechNova Solutions</div>
                    <div class="location">Durban, KZN</div>
                    <asp:Button CssClass="apply-btn" Text="Apply" runat="server" OnClick="ApplyJob_Click" CommandArgument="1" />
                </div>
                <div class="job-ad">
                    <div class="job-title">IT Support Technician</div>
                    <div class="company">InfraSys Ltd</div>
                    <div class="location">Remote / PMB</div>
                    <asp:Button CssClass="apply-btn" Text="Apply" runat="server" OnClick="ApplyJob_Click" CommandArgument="2" />
                </div>
            </div>

            <!-- CENTER PROFILE -->
            <div class="profile-card">
                <div class="header">
                    <div class="profile-image">
                        <asp:Image ID="ProfileImage" runat="server" ImageUrl="~/images/profile.jpg" AlternateText="Profile Picture" />
                    </div>
                    <div class="name"><asp:Label ID="lblFullName" runat="server" Text="Leeh Hleh" /></div>
                    <asp:Button 
                        ID="EditButton" 
                        runat="server" 
                        Text="Edit Profile" 
                        CssClass="edit-button" 
                        OnClick="EditButton_Click" />
                </div>

                <div class="tabs">
                    <div class="tab active">Posts</div>
                    <div class="tab">Photos</div>
                    <div class="tab">Reels</div>
                </div>

                <div class="bio-section">
                    <div class="bio-item">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41L9 16.17z"/></svg>
                        <span class="bio-text">Works at <strong><asp:Label ID="lblWork" runat="server" Text="Behind the Desk" /></strong></span>
                    </div>
                    <div class="bio-item">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41L9 16.17z"/></svg>
                        <span class="bio-text">Went to <strong><asp:Label ID="lblSchool" runat="server" Text="Ibisi High School Umzimkulu" /></strong></span>
                    </div>
                    <div class="bio-item">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41L9 16.17z"/></svg>
                        <span class="bio-text">Lives in <strong><asp:Label ID="lblLocation" runat="server" Text="Pietermaritzburg, KZN" /></strong></span>
                    </div>
                    <div class="bio-item">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41L9 16.17z"/></svg>
                        <span class="bio-text">From <strong><asp:Label ID="lblHometown" runat="server" Text="Durban, KZN" /></strong></span>
                    </div>
                    <div class="see-more" onclick="seeMore()">
                        See more about Leeh
                    </div>
                </div>

                <div class="footer">
                    © 2025 <asp:Label ID="lblFooterName" runat="server" Text="Leeh Hleh" />. All rights reserved.
                </div>
            </div>

            <!-- RIGHT JOB AD -->
            <div class="ad-column">
                <h3>🚀 Hot Opportunities</h3>
                <div class="job-ad">
                    <div class="job-title">Web Designer (UI/UX)</div>
                    <div class="company">CreativeWave</div>
                    <div class="location">Johannesburg</div>
                    <asp:Button CssClass="apply-btn" Text="Apply" runat="server" OnClick="ApplyJob_Click" CommandArgument="3" />
                </div>
                <div class="job-ad">
                    <div class="job-title">Junior .NET Developer</div>
                    <div class="company">CodeForge SA</div>
                    <div class="location">Hybrid / Cape Town</div>
                    <asp:Button CssClass="apply-btn" Text="Apply" runat="server" OnClick="ApplyJob_Click" CommandArgument="4" />
                </div>
            </div>
        </div>
    </form>

    <!-- JavaScript -->
    <script>
        function toggleDarkMode() {
            const darkModeEnabled = localStorage.getItem("darkMode") === "true";

            // Toggle state
            const newMode = !darkModeEnabled;
            localStorage.setItem("darkMode", newMode);

            applyDarkMode(newMode);
        }

        function applyDarkMode(dark) {
            const body = document.body;
            const elements = document.querySelectorAll('.ad-column, .profile-card, .footer, .bio-text, .job-ad, .job-title, .company, .location');
            const seeMore = document.querySelector('.see-more');
            const btn = document.querySelector('.dark-mode-toggle');

            if (dark) {
                body.style.backgroundColor = '#0f0f0f';
                elements.forEach(el => {
                    el.style.backgroundColor = '#1a1a1a';
                    el.style.color = '#e0e0e0';
                });
                seeMore.style.color = '#6ea8ff';
                btn.textContent = '☀️ Light Mode';
            } else {
                body.style.backgroundColor = '#f3f4f6';
                elements.forEach(el => {
                    el.style.backgroundColor = '';
                    el.style.color = '#1a1a1a';
                });
                seeMore.style.color = '#0066cc';
                btn.textContent = '🌙 Dark Mode';
            }
        }

        // Apply saved dark mode on load
        window.onload = function () {
            const darkModeEnabled = localStorage.getItem("darkMode") === "true";
            applyDarkMode(darkModeEnabled);
        };

        function seeMore() {
            alert("Leeh is a passionate developer from KZN, specializing in full-stack .NET applications. Connect to learn more!");
        }
    </script>
</body>
</html>