using System;
using System.Collections.Generic;
using System.Web.UI;

namespace Hackathon2
{
    public partial class MyWords : System.Web.UI.Page
    {
        
        private static Dictionary<string, string> Words = new Dictionary<string, string>
        {
            { "apple", "fruit" },
            { "home", "peace" },
            { "fun", "enjoy" },
            {"RCB","Cricket Team" }
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlAdd.Visible = false;
                pnlList.Visible = false;
                lblError.Visible = false;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string word = txtWord.Text.Trim().ToLower();

            if (Words.ContainsKey(word))
            {
                lblWord.Text = word;
                txtTranslation.Text = Words[word];
                pnlAdd.Visible = true;
                lblError.Visible = false;
            }
            else
            {
                lblError.Text = $"'{word}' is not present in the application. Please try another word.";
                lblError.Visible = true;
                pnlAdd.Visible = false;
                pnlList.Visible = false;
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string word = lblWord.Text.Trim().ToLower();
            string translation = txtTranslation.Text.Trim();

            if (!string.IsNullOrEmpty(word) && !string.IsNullOrEmpty(translation))
            {
                Words[word] = translation;
                gvWords.DataSource = Words;
                gvWords.DataBind();
                pnlList.Visible = true;
                lblError.Visible = false;
            }
        }
    }
}
