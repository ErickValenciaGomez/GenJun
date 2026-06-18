using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace P15R01_MVC_EEVG.Helpers
{
    public static class NavigationExtension
    {
        public static string IsActive(this HtmlHelper htmlHelper, string action, string controller)
        {
            var routeData = htmlHelper.ViewContext.RouteData;

            string currentAction = routeData.Values["action"]?.ToString();
            string currentController = routeData.Values["controller"]?.ToString();

            // Compara si el controlador y la acción actuales coinciden con los del enlace
            bool isCurrent = string.Equals(currentController, controller, StringComparison.OrdinalIgnoreCase) &&
                             string.Equals(currentAction, action, StringComparison.OrdinalIgnoreCase);

            return isCurrent ? "active" : "";
        }
    }
}