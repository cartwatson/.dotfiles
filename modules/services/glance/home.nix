{
  name = "Home";
  columns = [
    {
      size = "small";
      widgets = [
        {
          type = "calendar";
          "first-day-of-week" = "monday";
        }
        {
          type = "group";
          widgets = [
            {
              type = "bookmarks";
              title = "SelfHosted";
              groups = [
                {
                  title = "Admin";
                  color = "\${GRUVBOX_RED}";
                  links = [
                    { title = "Logs"; url = "https://logs.jjwatson.dev" ; }
                  ];
                }
                {
                  title = "Watson";
                  color = "\${GRUVBOX_PURPLE}";
                  links = [
                    { title = "Budget"; url = "https://budget.jjwatson.dev" ; }
                  ];
                }
              ];
            }
            {
              type = "bookmarks";
              title = "Cycling";
              groups = [
                {
                  color = "\${GRUVBOX_RED}";
                  links = [
                    {
                      title = "Shoppin'";
                      color = "\${GRUVBOX_RED}";
                      links = [
                        { title = "Jenson"; url = "https://www.jensonusa.com/" ; }
                        { title = "Performance Bicycle"; url = "" ; }
                        { title = "PinkBike"; url = "https://www.pinkbike.com/buysell/" ; }
                        { title = "Buycycle"; url = "https://buycycle.com/en-us" ; }
                        { title = "FB Marketplace"; url = "https://www.facebook.com/%2Fmarketplace/" ; }
                        { title = "ENVE Stickers"; url = "https://www.slikgraphics.com/make/enve/" ; }
                      ];
                    }
                    {
                      title = "Wrenchin'";
                      color = "\${GRUVBOX_PURPLE}";
                      links = [
                        { title = "Shimano Manuals"; url = "https://si.shimano.com/en/" ; }
                        { title = "Shimano Torque Chart"; url = "https://si.shimano.com/en/pdfs/dm/TORQUE/DM-TORQUE-00-ENG.pdf" ; }
                        { title = "ENVE Melee V1"; url = "https://support.enve.com/hc/en-us/sections/7486829607195-Melee-view-all" ; }
                        { title = "Specialized Aethos Gen 1 (only works on mercury)"; url = "file:///home/cwatson/Downloads/SpecializedAethosGen1-Manual.pdf" ; }
                      ];
                    }
                  ];
                }
              ];
            }
            {
              type = "bookmarks";
              title = "idx";
              groups = [
                {
                  title = "Personal";
                  color = "\${GRUVBOX_RED}";
                  links = [
                    { title = "recipes"; url = "https://github.com/cartwatson/idx/tree/main/personal/recipes" ; }
                    { title = "maintenance"; url = "https://github.com/cartwatson/idx/tree/main/personal/maintenance" ; }
                  ];
                }
                {
                  title = "Liked Articles";
                  color = "\${GRUVBOX_BLUE}";
                  links = [
                    { title = "HN - doing hard things"; url = "https://news.ycombinator.com/item?id=44560943" ; }
                    { title = "HN - find your people"; url = "https://news.ycombinator.com/item?id=44074017" ; }
                    { title = "Advice that actually worked for me"; url = "https://nabeelqu.substack.com/p/advice?r=hheyu&selection=f0b1192c-03c6-4fc0-97a8-39476c2b3157&utm_campaign=post-share-selection&utm_medium=web&triedRedirect=true#:~:text=Get%20in%20the%20habit%20of%20Fermi%20estimation%2C%20looking%20up%20key%20quantities%2C%20and%20using%20upper%20and%20lower%20bounds" ; }
                    { title = "Thoughts on thinking"; url = "https://dcurt.is/thinking" ; }
                    { title = "The Promised LAN"; url = "https://notes.pault.ag/tpl/" ; }
                    { title = "12 Steps To Better Code"; url = "https://www.joelonsoftware.com/2000/08/09/the-joel-test-12-steps-to-better-code/" ; }
                    { title = "Writing Functional Specs"; url = "https://www.joelonsoftware.com/2000/10/02/painless-functional-specifications-part-1-why-bother/" ; }
                    { title = "Thin Desires Are Eating Your Life"; url = "https://www.joanwestenberg.com/thin-desires-are-eating-your-life/" ; }
                    { title = "Retro Tech Household"; url = "https://havenweb.org/2026/05/28/retro-tech.html#the-family-computer" ; }
                  ];
                }
              ];
            }
          ];
        }
      ];
    }
    {
      size = "full";
      widgets = [
        {
          type = "group";
          widgets = [
            {
              type = "hacker-news";
            }
            {
              type = "reddit";
              subreddit = "nixos";
              "show-thumbnails" = false;
              "sort-by" = "top";
              "top-period" = "day";
            }
            {
              type = "reddit";
              subreddit = "selfhosted";
              "show-thumbnails" = false;
              "sort-by" = "top";
              "top-period" = "day";
            }
            {
              type = "reddit";
              subreddit = "crmo";
              "show-thumbnails" = false;
              "sort-by" = "top";
              "top-period" = "week";
            }
            {
              type = "rss";
              title = "selfhst";
              style = "vertical-list";
              feeds = [
                {
                  url = "https://selfh.st/rss";
                  title = "selfh.st";
                }
              ];
            }
            {
              type = "rss";
              title = "Bitwarden";
              style = "vertical-list";
              feeds = [
                {
                  url = "https://bitwarden.com/blog/feed.xml";
                  title = "Bitwarden";
                }
              ];
            }
            {
              type = "rss";
              title = "NPR";
              style = "vertical-list";
              feeds = [
                {
                  url = "https://feeds.npr.org/1004/rss.xml";
                  title = "World News";
                }
              ];
            }
            {
              type = "rss";
              title = "NPR-Science";
              style = "vertical-list";
              feeds = [
                {
                  url = "https://feeds.npr.org/1007/rss.xml";
                  title = "Science";
                }
                {
                  url = "https://feeds.npr.org/1026/rss.xml";
                  title = "Space";
                }
              ];
            }
          ];
        }
        {
          type = "split-column";
          widgets = [
            {
              type = "videos";
              title = "CS + Math";
              style = "vertical-list";
              "collapse-after-rows" = 2;
              limit = 5;
              channels = [
                "UCYO_jab_esuFRV4b17AJtAw"  # 3blue1brown
                "UCUMwY9iS8oMyWDYIe6_RmoA"  # NoBoilerplate
                "UC5--wS0Ljbin1TjWQX6eafA"  # BigboxSWE
              ];
            }
            {
              type = "videos";
              title = "Gaming";
              style = "vertical-list";
              "collapse-after-rows" = 2;
              limit = 5;
              channels = [
                "UC4rqhyiTs7XyuODcECvuiiQ"  # Scott the Woz
                "UCsvn_Po0SmunchJYOWpOxMg"  # Dunkey
                "UC0VVYtw21rg2cokUystu2Dw"  # Smallant
              ];
            }
            {
              type = "videos";
              title = "Homelab";
              style = "vertical-list";
              "collapse-after-rows" = 2;
              limit = 5;
              channels = [
                "UCgdTVe88YVSrOZ9qKumhULQ"  # Hardware Haven
                "UCR-DXc1voovS8nhAvccRZhg"  # Jeff Geerling
                "UCsnGwSIHyoYN0kiINAGUKxg"  # Wolfgang
              ];
            }
            {
              type = "videos";
              title = "Misc";
              style = "vertical-list";
              "collapse-after-rows" = 2;
              limit = 5;
              channels = [
                "UCtHaxi4GTYDpJgMSGy7AeSw"  # Micheal Reeves
                "UCUW49KGPezggFi0PGyDvcvg"  # Zack Friedman
              ];
            }
          ];
        }
      ];
    }
    {
      size = "small";
      widgets = [
        # {
        #   type = "weather";
        #   location = { _secret = "\${LOCATION}"; };
        #   units = "imperial";
        #   "hour-format" = "24h";
        # }
        {
          type = "search";
          title = "Wikipedia Search";
          "new-tab" = true;
          "search-engine" = "https://en.wikipedia.org/w/index.php?search={QUERY}";
          bangs = [
            { title = "Google"; shortcut = "!g"; url = "https://www.google.com/search?q={QUERY}" ; }
            { title = "YouTube"; shortcut = "!yt"; url = "https://www.youtube.com/results?search_query={QUERY}" ; }
            { title = "nixpkgs"; shortcut = "!n"; url = "https://search.nixos.org/packages?sort=relevance&query={QUERY}" ; }
            { title = "nixopts"; shortcut = "!no"; url = "https://search.nixos.org/options?sort=relevance&query={QUERY}" ; }
          ];
        }
        {
          type = "releases";
          title = "tools";
          cache = "1d";
          repositories = [
            "helix-editor/helix"
            "ifd3f/caligula"
          ];
        }
        {
          type = "releases";
          title = "3DS releases";
          cache = "1d";
          repositories = [
            "DS-Homebrew/nds-bootstrap"
            "LumaTeam/Luma3DS"
            "mgba-emu/mgba"
            "mtheall/ftpd"
            "zoeyjodon/moonlight-N3DS"
            "astronautlevel2/Anemone3DS"
            "Universal-Team/Universal-Updater"
            "d0k3/GodMode9"
          ];
        }
      ];
    }
  ];
}
