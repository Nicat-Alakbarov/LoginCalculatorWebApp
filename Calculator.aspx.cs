using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LoginCalculatorWebApp
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }
        }

        protected void btn_calc_ServerClick(object sender, EventArgs e)
        {
            try
            {
                decimal.TryParse(txt_firstnumber.Value, out decimal firstnum);
                decimal.TryParse(txt_secondnumber.Value, out decimal secondnum);
                string ope = txt_operation.Value;
                decimal result = 0;
                switch (ope)
                {
                    case "+":
                        result = firstnum + secondnum;
                        break;
                    case "-":
                        result = firstnum - secondnum;
                        break;
                    case "*":
                        result = firstnum * secondnum;
                        break;
                    case "/":
                        result = firstnum / secondnum;
                        break;
                }
                txt_result.Value = result.ToString("0.###");
            }
            catch (DivideByZeroException ex)
            {
                txt_result.Value = "Sıfıra bölmək olmaz!";
            }
            catch (Exception ex)
            {
                txt_result.Value = "Bilinməyən xəta. " + ex.Message.ToString();
            }
        }

        protected void btn_logout_ServerClick(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}