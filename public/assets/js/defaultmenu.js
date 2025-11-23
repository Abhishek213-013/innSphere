"use strict";

const ANIMATION_DURATION = 300;

class PopperObject {
  instance = null;
  reference = null;
  popperTarget = null;

  constructor(reference, popperTarget) {
    this.init(reference, popperTarget);
  }

  init(reference, popperTarget) {
    this.reference = reference;
    this.popperTarget = popperTarget;
    this.instance = Popper.createPopper(this.reference, this.popperTarget, {
      placement: "bottom",
      strategy: "relative",
      resize: true,
      modifiers: [
        {
          name: "computeStyles",
          options: {
            adaptive: false,
          },
        },
      ],
    });

    document.addEventListener(
      "click",
      (e) => this.clicker(e, this.popperTarget, this.reference),
      false
    );

    const ro = new ResizeObserver(() => {
      this.instance.update();
    });

    ro.observe(this.popperTarget);
    ro.observe(this.reference);
  }

  clicker(event, popperTarget, reference) {
    if (
      document.getElementById("sidebar").classList.contains("collapsed") &&
      !popperTarget.contains(event.target) &&
      !reference.contains(event.target)
    ) {
      this.hide();
    }
  }

  hide() {
    this.instance.state.elements.popper.style.visibility = "hidden";
  }
}

class Poppers {
  subMenuPoppers = [];

  constructor() {
    this.init();
  }

  init() {
    document.querySelectorAll(".slide.has-sub").forEach((element) => {
      this.subMenuPoppers.push(
        new PopperObject(element, element.lastElementChild)
      );
      this.closePoppers();
    });
  }

  togglePopper(target) {
    if (
      window.getComputedStyle(target).visibility === "hidden" ||
      window.getComputedStyle(target).visibility === undefined
    ) {
      target.style.visibility = "visible";
    } else {
      target.style.visibility = "hidden";
    }
  }

  updatePoppers() {
    this.subMenuPoppers.forEach((element) => {
      element.instance.state.elements.popper.style.display = "none";
      element.instance.update();
    });
  }

  closePoppers() {
    this.subMenuPoppers.forEach((element) => {
      element.hide();
    });
  }
}

class MenuManager {
  constructor() {
    this.sidebar = document.getElementById("sidebar");
    this.mainContentDiv = document.querySelector(".main-content");
    this.slideHasSub = document.querySelectorAll(".nav > ul > .slide.has-sub");
    this.firstLevelItems = document.querySelectorAll(".nav > ul > .slide.has-sub > a");
    this.innerLevelItems = document.querySelectorAll(".nav > ul > .slide.has-sub .slide.has-sub > a");
    this.poppersInstance = new Poppers();
    this.windowPreSize = [window.innerWidth];
    this.headerToggleBtn = document.querySelector(".sidemenu-toggle");
    
    this.init();
  }

  init() {
    this.setupEventListeners();
    this.setNavActive();
    this.checkHoriMenu();
    
    if (window.innerWidth <= 992) {
      this.mainContentDiv.addEventListener("click", () => this.menuClose());
    }

    this.setupDefaultOpenMenus();
    this.setupResizeHandler();
    this.switcherArrowFn();
    
    if (!localStorage.getItem("ynexlayout") && 
        !localStorage.getItem("ynexnavstyles") && 
        !localStorage.getItem("ynexverticalstyles") && 
        !document.querySelector(".landing-body") && 
        document.querySelector("html").getAttribute("data-nav-layout") !== "horizontal") {
      this.iconOverayFn();
    }
    
    if (document.querySelector("html").getAttribute("dir") === "rtl") {
      this.rtlFn();
    }
    
    if (document.querySelector("html").getAttribute("data-nav-layout") === "horizontal" && 
        !document.querySelector(".landing-body")) {
      setTimeout(() => {
        this.horizontalClickFn();
      }, 1000);
    }
    
    this.toggleSidemenu();
    
    if (document.querySelector("html").getAttribute("data-vertical-style") === "detached") {
      document.querySelector("html").removeAttribute("data-toggled");
    }
    
    if ((document.querySelector("html").getAttribute("data-nav-style") === "menu-hover" ||
         document.querySelector("html").getAttribute("data-nav-style") === "icon-hover") &&
        window.innerWidth >= 992) {
      this.clearNavDropdown();
    }
    
    if (window.innerWidth < 992) {
      document.querySelector("html").setAttribute("data-toggled", "close");
    }
  }

  setupEventListeners() {
    this.firstLevelItems.forEach((element) => {
      element.addEventListener("click", (e) => this.handleFirstLevelClick(e, element));
    });

    this.innerLevelItems.forEach((element) => {
      element.addEventListener("click", (e) => this.handleInnerLevelClick(e, element));
    });

    this.headerToggleBtn.addEventListener("click", () => this.toggleSidemenu());
    
    window.addEventListener("resize", () => this.handleResize());
    
    window.addEventListener("unload", () => {
      this.mainContentDiv.removeEventListener("click", this.clearNavDropdown);
      window.removeEventListener("resize", this.handleResize);
      document.querySelectorAll(".main-menu li > .side-menu__item").forEach((ele) =>
        ele.removeEventListener("click", this.doubleClickFn)
      );
    });
    
    document.querySelector(".main-content").addEventListener("click", () => {
      document.querySelectorAll(".slide-menu").forEach((ele) => {
        if (document.querySelector("html").getAttribute("data-toggled") == "menu-click-closed" ||
            document.querySelector("html").getAttribute("data-toggled") == "icon-click-closed") {
          ele.style.display = "none";
        }
      });
    });
  }

  handleFirstLevelClick(e, element) {
    let html = document.querySelector("html");
    if ((html.getAttribute("data-nav-style") != "menu-hover" && 
         html.getAttribute("data-nav-style") != "icon-hover") || 
        window.innerWidth < 992 || 
        (!html.getAttribute("data-toggled") && 
         html.getAttribute("data-nav-layout") != "horizontal")) {
      
      const parentMenu = element.closest(".nav.sub-open");
      if (parentMenu) {
        parentMenu.querySelectorAll(":scope > ul > .slide.has-sub > a").forEach((el) => {
          if (el.nextElementSibling.style.display === "block" || 
              window.getComputedStyle(el.nextElementSibling).display === "block") {
            this.slideUp(el.nextElementSibling);
          }
        });
      }
      this.slideToggle(element.nextElementSibling);
    }
  }

  handleInnerLevelClick(e, element) {
    let html = document.querySelector("html");
    if ((html.getAttribute("data-nav-style") != "menu-hover" && 
         html.getAttribute("data-nav-style") != "icon-hover") || 
        window.innerWidth < 992 || 
        (!html.getAttribute("data-toggled") && 
         html.getAttribute("data-nav-layout") != "horizontal")) {
      
      const innerMenu = element.closest(".slide-menu");
      if (innerMenu) {
        innerMenu.querySelectorAll(":scope .slide.has-sub > a").forEach((el) => {
          if (el.nextElementSibling && el.nextElementSibling?.style.display === "block") {
            this.slideUp(el.nextElementSibling);
          }
        });
      }
      this.slideToggle(element.nextElementSibling);
    }
  }

  slideUp(target, duration = ANIMATION_DURATION) {
    const { parentElement } = target;
    parentElement.classList.remove("open");
    target.style.transitionProperty = "height, margin, padding";
    target.style.transitionDuration = `${duration}ms`;
    target.style.boxSizing = "border-box";
    target.style.height = `${target.offsetHeight}px`;
    target.offsetHeight;
    target.style.overflow = "hidden";
    target.style.height = 0;
    target.style.paddingTop = 0;
    target.style.paddingBottom = 0;
    target.style.marginTop = 0;
    target.style.marginBottom = 0;
    
    window.setTimeout(() => {
      target.style.display = "none";
      target.style.removeProperty("height");
      target.style.removeProperty("padding-top");
      target.style.removeProperty("padding-bottom");
      target.style.removeProperty("margin-top");
      target.style.removeProperty("margin-bottom");
      target.style.removeProperty("overflow");
      target.style.removeProperty("transition-duration");
      target.style.removeProperty("transition-property");
    }, duration);

    const listItem = target.closest("li");
    if (listItem) {
      const siblingUL = listItem.querySelector("ul");
      if (siblingUL) {
        siblingUL.classList.remove("force-left");
      }
    }
  }

  slideDown(target, duration = ANIMATION_DURATION) {
    const { parentElement } = target;
    parentElement.classList.add("open");
    target.style.removeProperty("display");
    let { display } = window.getComputedStyle(target);
    if (display === "none") display = "block";
    target.style.display = display;
    const height = target.offsetHeight;
    target.style.overflow = "hidden";
    target.style.height = 0;
    target.style.paddingTop = 0;
    target.style.paddingBottom = 0;
    target.style.marginTop = 0;
    target.style.marginBottom = 0;
    target.offsetHeight;
    target.style.boxSizing = "border-box";
    target.style.transitionProperty = "height, margin, padding";
    target.style.transitionDuration = `${duration}ms`;
    target.style.height = `${height}px`;
    target.style.removeProperty("padding-top");
    target.style.removeProperty("padding-bottom");
    target.style.removeProperty("margin-top");
    target.style.removeProperty("margin-bottom");
    
    window.setTimeout(() => {
      target.style.removeProperty("height");
      target.style.removeProperty("overflow");
      target.style.removeProperty("transition-property");
      target.style.removeProperty("transition-duration");
    }, duration);

    this.positionDropdown(target);
  }

  positionDropdown(target) {
    let html = document.documentElement;
    const listItem = target.closest("li");
    const dropdownRect = listItem.getBoundingClientRect();
    const dropdownWidth = target.getBoundingClientRect().width;
    const rightEdge = dropdownRect.right + dropdownWidth;
    const leftEdge = dropdownRect.left - dropdownWidth;

    if (html.getAttribute("dir") == "rtl") {
      if (leftEdge < 0) {
        target.classList.add('force-left');
      } else {
        if (listItem.closest('ul').classList.contains('force-left') && rightEdge < window.innerWidth) {
          target.classList.add('force-left');
        } else {
          target.classList.remove('force-left');
        }
      }
    } else {
      if (rightEdge > window.innerWidth) {
        target.classList.add('force-left');
      } else {
        if (listItem.closest('ul').classList.contains('force-left') && leftEdge > 0) {
          target.classList.add('force-left');
        } else if (leftEdge < 0) {
          target.classList.remove('force-left');
        } else {
          target.classList.remove('force-left');
        }
      }
    }
  }

  slideToggle(target, duration = ANIMATION_DURATION) {
    let html = document.querySelector("html");
    if (!(
      (html.getAttribute("data-nav-style") === "menu-hover" &&
       html.getAttribute("data-toggled") === "menu-hover-closed" &&
       window.innerWidth >= 992) ||
      (html.getAttribute("data-nav-style") === "icon-hover" &&
       html.getAttribute("data-toggled") === "icon-hover-closed" &&
       window.innerWidth >= 992)
    ) && target && target.nodeType != 3) {
      if (window.getComputedStyle(target).display === "none") {
        return this.slideDown(target, duration);
      }
      return this.slideUp(target, duration);
    }
  }

  menuClose() {
    let html = document.querySelector("html");
    html.setAttribute("data-toggled", "close");
    document.querySelector("#responsive-overlay")?.classList.remove("active");
  }

  setNavActive() {
    let currentPath = window.location.pathname.split("/")[0];
    currentPath = location.pathname == "/" ? "index.html" : location.pathname.substring(1);
    currentPath = currentPath.substring(currentPath.lastIndexOf("/") + 1);
    
    document.querySelectorAll(".side-menu__item").forEach((e) => {
      if (currentPath === "/") currentPath = "index.html";
      if (e.getAttribute("href") === currentPath) {
        e.classList.add("active");
        e.parentElement.classList.add("active");
        let parent = e.closest("ul");
        let parentNotMain = e.closest("ul:not(.main-menu)");
        let hasParent = true;
        
        while (hasParent) {
          if (parent) {
            parent.classList.add("active");
            parent.previousElementSibling.classList.add("active");
            parent.parentElement.classList.add("active");

            if (parent.parentElement.classList.contains("has-sub")) {
              let elemrntRef = parent.parentElement.parentElement.parentElement;
              elemrntRef.classList.add("open", "active");
              elemrntRef.firstElementChild.classList.add("active");
              elemrntRef.children[1].style.display = "block";
              Array.from(elemrntRef.children[1].children).map((element) => {
                if (element.classList.contains("active")) {
                  element.children[1].style.display = "block";
                }
              });
            }

            if (parent.classList.contains("child1")) {
              this.slideDown(parent);
            }
            parent = parent.parentElement.closest("ul");
            if (parent && parent.closest("ul:not(.main-menu)")) {
              parentNotMain = parent.closest("ul:not(.main-menu)");
            }
            if (!parentNotMain) hasParent = false;
          } else {
            hasParent = false;
          }
        }
      }
    });
  }

  checkHoriMenu() {
    let menuNav = document.querySelector(".main-menu");
    let mainContainer1 = document.querySelector(".main-sidebar");
    let slideLeft = document.querySelector(".slide-left");
    let slideRight = document.querySelector(".slide-right");
    let marginLeftValue = Math.ceil(
      Number(window.getComputedStyle(menuNav).marginLeft.split("px")[0])
    );
    let marginRightValue = Math.ceil(
      Number(window.getComputedStyle(menuNav).marginRight.split("px")[0])
    );
    let check = menuNav.scrollWidth - mainContainer1.offsetWidth;
    
    if (menuNav.scrollWidth > mainContainer1.offsetWidth) {
      slideRight.classList.remove("hidden");
      slideLeft.classList.add("hidden");
    } else {
      slideRight.classList.add("hidden");
      slideLeft.classList.add("hidden");
      menuNav.style.marginLeft = "0px";
      menuNav.style.marginRight = "0px";
    }

    if (document.querySelector("html").getAttribute("data-nav-layout") === "horizontal" && window.innerWidth > 992) {
      let activeMenus = document.querySelectorAll(".slide.has-sub.open > ul");
      activeMenus.forEach((e) => {
        let target = e;
        let html = document.documentElement;
        const listItem = target.closest("li");
        const dropdownRect = listItem.getBoundingClientRect();
        const dropdownWidth = target.getBoundingClientRect().width;
        const rightEdge = dropdownRect.right + dropdownWidth;
        const leftEdge = dropdownRect.left - dropdownWidth;

        if (html.getAttribute("dir") == "rtl") {
          if (e.classList.contains("child1")) {
            if (dropdownRect.left < 0) {
              this.clearNavDropdown();
            }
          }
          if (leftEdge < 0) {
            target.classList.add('force-left');
          } else {
            if (listItem.closest('ul').classList.contains('force-left') && rightEdge < window.innerWidth) {
              target.classList.add('force-left');
            } else {
              target.classList.remove('force-left');
            }
          }
        } else {
          if (e.classList.contains("child1")) {
            if (dropdownRect.right > window.innerWidth) {
              this.clearNavDropdown();
            }
          }
          if (rightEdge > window.innerWidth) {
            target.classList.add('force-left');
          } else {
            if (listItem.closest('ul').classList.contains('force-left') && leftEdge > 0) {
              target.classList.add('force-left');
            } else if (leftEdge < 0) {
              target.classList.remove('force-left');
            } else {
              target.classList.remove('force-left');
            }
          }
        }
      });
    }

    if (!(document.querySelector("html").getAttribute("dir") === "rtl")) {
      if (menuNav.scrollWidth > mainContainer1.offsetWidth) {
        if (Math.abs(check) < Math.abs(marginLeftValue)) {
          menuNav.style.marginLeft = -check + "px";
          slideLeft.classList.remove("hidden");
          slideRight.classList.add("hidden");
        }
      }
      if (marginLeftValue == 0) {
        slideLeft.classList.add("hidden");
      } else {
        slideLeft.classList.remove("hidden");
      }
    } else {
      if (menuNav.scrollWidth > mainContainer1.offsetWidth) {
        if (Math.abs(check) < Math.abs(marginRightValue)) {
          menuNav.style.marginRight = -check + "px";
          slideLeft.classList.remove("hidden");
          slideRight.classList.add("hidden");
        }
      }
      if (marginRightValue == 0) {
        slideLeft.classList.add("hidden");
      } else {
        slideLeft.classList.remove("hidden");
      }
    }
    if (marginLeftValue != 0 || marginRightValue != 0) {
      slideLeft.classList.remove("hidden");
    }
  }

  clearNavDropdown() {
    document.querySelectorAll("ul.slide-menu").forEach((e) => {
      let parent = e.closest("ul");
      let parentNotMain = e.closest("ul:not(.main-menu)");
      if (parent) {
        let hasParent = parent.closest("ul.main-menu");
        while (hasParent) {
          parent.classList.add("active");
          this.slideUp(parent);
          parent = parent.parentElement.closest("ul");
          parentNotMain = parent.closest("ul:not(.main-menu)");
          if (!parentNotMain) hasParent = false;
        }
      }
    });
  }

  setupDefaultOpenMenus() {
    document.querySelectorAll(".slide.has-sub.open").forEach((element) => {
      element.lastElementChild.style.display = "block";
    });
  }

  toggleSidemenu() {
    let html = document.querySelector("html");
    let sidemenuType = html.getAttribute("data-nav-layout");

    if (window.innerWidth >= 992) {
      if (sidemenuType === "vertical") {
        this.sidebar.removeEventListener("mouseenter", this.mouseEntered);
        this.sidebar.removeEventListener("mouseleave", this.mouseLeave);
        this.sidebar.removeEventListener("click", this.icontextOpen);
        this.mainContentDiv.removeEventListener("click", this.icontextClose);
        document.querySelectorAll(".main-menu li > .side-menu__item").forEach((ele) =>
          ele.removeEventListener("click", this.doubleClickFn)
        );

        let verticalStyle = html.getAttribute("data-vertical-style");
        switch (verticalStyle) {
          case "closed":
            html.removeAttribute("data-nav-style");
            if (html.getAttribute("data-toggled") === "close-menu-close") {
              html.removeAttribute("data-toggled");
            } else {
              html.setAttribute("data-toggled", "close-menu-close");
            }
            break;
          case "overlay":
            html.removeAttribute("data-nav-style");
            if (html.getAttribute("data-toggled") === "icon-overlay-close") {
              html.removeAttribute("data-toggled", "icon-overlay-close");
              this.sidebar.removeEventListener("mouseenter", this.mouseEntered);
              this.sidebar.removeEventListener("mouseleave", this.mouseLeave);
            } else {
              if (window.innerWidth >= 992) {
                html.setAttribute("data-toggled", "icon-overlay-close");
                this.sidebar.addEventListener("mouseenter", () => this.mouseEntered());
                this.sidebar.addEventListener("mouseleave", () => this.mouseLeave());
              } else {
                this.sidebar.removeEventListener("mouseenter", this.mouseEntered);
                this.sidebar.removeEventListener("mouseleave", this.mouseLeave);
              }
            }
            break;
          case "icontext":
            html.removeAttribute("data-nav-style");
            if (html.getAttribute("data-toggled") === "icon-text-close") {
              html.removeAttribute("data-toggled", "icon-text-close");
              this.sidebar.removeEventListener("click", this.icontextOpen);
              this.mainContentDiv.removeEventListener("click", this.icontextClose);
            } else {
              html.setAttribute("data-toggled", "icon-text-close");
              if (window.innerWidth >= 992) {
                this.sidebar.addEventListener("click", () => this.icontextOpen());
                this.mainContentDiv.addEventListener("click", () => this.icontextClose());
              } else {
                this.sidebar.removeEventListener("click", this.icontextOpen);
                this.mainContentDiv.removeEventListener("click", this.icontextClose);
              }
            }
            break;
          case "doublemenu":
            html.removeAttribute("data-nav-style");
            if (html.getAttribute("data-toggled") === "double-menu-open") {
              html.setAttribute("data-toggled", "double-menu-close");
              if (document.querySelector(".slide-menu")) {
                document.querySelectorAll(".slide-menu").forEach((e) => {
                  if (e.classList.contains("double-menu-active")) {
                    e.classList.remove("double-menu-active");
                  }
                });
              }
            } else {
              let sidemenu = document.querySelector(".side-menu__item.active");
              if (sidemenu) {
                html.setAttribute("data-toggled", "double-menu-open");
                if (sidemenu.nextElementSibling) {
                  sidemenu.nextElementSibling.classList.add("double-menu-active");
                } else {
                  html.setAttribute("data-toggled", "double-menu-close");
                }
              }
            }
            this.doublemenu();
            break;
          case "detached":
            if (html.getAttribute("data-toggled") === "detached-close") {
              html.removeAttribute("data-toggled", "detached-close");
              this.sidebar.removeEventListener("mouseenter", this.mouseEntered);
              this.sidebar.removeEventListener("mouseleave", this.mouseLeave);
            } else {
              html.setAttribute("data-toggled", "detached-close");
              if (window.innerWidth >= 992) {
                this.sidebar.addEventListener("mouseenter", () => this.mouseEntered());
                this.sidebar.addEventListener("mouseleave", () => this.mouseLeave());
              } else {
                this.sidebar.removeEventListener("mouseenter", this.mouseEntered);
                this.sidebar.removeEventListener("mouseleave", this.mouseLeave);
              }
            }
            break;
          case "default":
            this.iconOverayFn();
            html.removeAttribute("data-toggled");
            break;
        }
        let menuclickStyle = html.getAttribute("data-nav-style");
        switch (menuclickStyle) {
          case "menu-click":
            if (html.getAttribute("data-toggled") === "menu-click-closed") {
              html.removeAttribute("data-toggled");
            } else {
              html.setAttribute("data-toggled", "menu-click-closed");
            }
            break;
          case "menu-hover":
            if (html.getAttribute("data-toggled") === "menu-hover-closed") {
              html.removeAttribute("data-toggled");
              this.setNavActive();
            } else {
              html.setAttribute("data-toggled", "menu-hover-closed");
              this.clearNavDropdown();
            }
            break;
          case "icon-click":
            if (html.getAttribute("data-toggled") === "icon-click-closed") {
              html.removeAttribute("data-toggled");
            } else {
              html.setAttribute("data-toggled", "icon-click-closed");
            }
            break;
          case "icon-hover":
            if (html.getAttribute("data-toggled") === "icon-hover-closed") {
              html.removeAttribute("data-toggled");
              this.setNavActive();
            } else {
              html.setAttribute("data-toggled", "icon-hover-closed");
              this.clearNavDropdown();
            }
            break;
        }
      }
    } else {
      if (html.getAttribute("data-toggled") === "close") {
        html.setAttribute("data-toggled", "open");
        let i = document.createElement("div");
        i.id = "responsive-overlay";
        setTimeout(() => {
          if (html.getAttribute("data-toggled") == "open") {
            document.querySelector("#responsive-overlay").classList.add("active");
            document.querySelector("#responsive-overlay").addEventListener("click", () => {
              document.querySelector("#responsive-overlay").classList.remove("active");
              this.menuClose();
            });
          }
          window.addEventListener("resize", () => {
            if (window.innerWidth >= 992) {
              document.querySelector("#responsive-overlay").classList.remove("active");
            }
          });
        }, 100);
      } else {
        html.setAttribute("data-toggled", "close");
      }
    }
  }

  mouseEntered() {
    document.querySelector("html").setAttribute("data-icon-overlay", "open");
  }

  mouseLeave() {
    document.querySelector("html").removeAttribute("data-icon-overlay");
  }

  icontextOpen() {
    document.querySelector("html").setAttribute("data-icon-text", "open");
  }

  icontextClose() {
    document.querySelector("html").removeAttribute("data-icon-text");
  }

  closedSidemenuFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-layout", "vertical");
    html.setAttribute("data-vertical-style", "closed");
    html.removeAttribute("data-nav-style", "");
    this.toggleSidemenu();
  }

  detachedFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-layout", "vertical");
    html.setAttribute("data-vertical-style", "detached");
    html.setAttribute("data-header-position", "fixed");
    html.removeAttribute("data-nav-style", "");
    this.toggleSidemenu();
  }

  iconTextFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-layout", "vertical");
    html.setAttribute("data-vertical-style", "icontext");
    html.removeAttribute("data-nav-style", "");
    this.toggleSidemenu();
  }

  iconOverayFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-layout", "vertical");
    html.setAttribute("data-vertical-style", "overlay");
    html.removeAttribute("data-nav-style", "");
    this.toggleSidemenu();
    this.setNavActive();
  }

  doubletFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-layout", "vertical");
    html.setAttribute("data-vertical-style", "doublemenu");
    html.removeAttribute("data-nav-style", "");
    this.toggleSidemenu();
  }

  menuClickFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-style", "menu-click");
    html.removeAttribute("data-hor-style");
    html.removeAttribute("data-vertical-style");
    this.toggleSidemenu();
    if (html.getAttribute("data-nav-layout") === "vertical") {
      this.setNavActive();
    }
  }

  menuhoverFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-style", "menu-hover");
    html.removeAttribute("data-hor-style");
    html.removeAttribute("data-vertical-style");

    document.querySelectorAll(".slide.has-sub").forEach((e) => {
      e.addEventListener("mouseenter", (event) => this.HoverToggleInnerMenuFn(event));
      e.addEventListener("mouseleave", (event) => this.HoverToggleInnerMenuRemoveForceFn(event));
    });
    this.toggleSidemenu();
    if (html.getAttribute("data-toggled") === "menu-hover-closed") {
      this.clearNavDropdown();
    }
  }

  iconClickFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-style", "icon-click");
    this.toggleSidemenu();
    if (html.getAttribute("data-nav-layout") === "vertical") {
      this.setNavActive();
    }
  }

  iconHoverFn() {
    let html = document.querySelector("html");
    html.setAttribute("data-nav-style", "icon-hover");
    this.toggleSidemenu();
    this.clearNavDropdown();
  }

  HoverToggleInnerMenuRemoveForceFn(event) {
    let element = event.currentTarget;
    let target = element.querySelector("ul");
    target.classList.remove("force-left");
  }

  HoverToggleInnerMenuFn(event) {
    let html = document.documentElement;
    let element = event.currentTarget;
    let target = element.querySelector("ul");
    if (element && html.getAttribute("data-nav-layout") == "horizontal" && 
        (html.getAttribute("data-nav-style") == "menu-hover" || 
         html.getAttribute("data-nav-style") == "icon-hover")) {
      const listItem = element.closest("li");
      const dropdownRect = listItem.getBoundingClientRect();
      const dropdownWidth = target.getBoundingClientRect().width;
      const rightEdge = dropdownRect.right + dropdownWidth;
      const leftEdge = dropdownRect.left - dropdownWidth;

      if (html.getAttribute("dir") == "rtl") {
        if (leftEdge < 0) {
          target.classList.add('force-left');
        } else {
          if (listItem.closest('ul').classList.contains('force-left') && rightEdge < window.innerWidth) {
            target.classList.add('force-left');
          } else {
            target.classList.remove('force-left');
          }
        }
      } else {
        if (rightEdge > window.innerWidth) {
          target.classList.add('force-left');
        } else {
          if (listItem.closest('ul').classList.contains('force-left') && leftEdge > 0) {
            target.classList.add('force-left');
          } else if (leftEdge < 0) {
            target.classList.remove('force-left');
          } else {
            target.classList.remove('force-left');
          }
        }
      }
    }
  }

  switcherArrowFn() {
    let slideLeft = document.querySelector(".slide-left");
    let slideRight = document.querySelector(".slide-right");

    function slideClick() {
      document.querySelectorAll(".slide").forEach((element) => {
        if (element.classList.contains("is-expanded") == true) {
          element.classList.remove("is-expanded");
        }
      });
      document.querySelectorAll(".slide-menu").forEach((element) => {
        if (element.classList.contains("open") == true) {
          element.classList.remove("open");
          element.style.display = "none";
        }
      });
    }

    slideLeft.addEventListener("click", () => {
      let menuNav = document.querySelector(".main-menu");
      let mainContainer1 = document.querySelector(".main-sidebar");
      let marginLeftValue = Math.ceil(
        Number(window.getComputedStyle(menuNav).marginLeft.split("px")[0])
      );
      let marginRightValue = Math.ceil(
        Number(window.getComputedStyle(menuNav).marginRight.split("px")[0])
      );
      let mainContainer1Width = mainContainer1.offsetWidth;
      
      if (menuNav.scrollWidth > mainContainer1.offsetWidth) {
        if (!(document.querySelector("html").getAttribute("dir") === "rtl")) {
          if (marginLeftValue < 0 && !(Math.abs(marginLeftValue) < mainContainer1Width)) {
            menuNav.style.marginRight = 0;
            menuNav.style.marginLeft =
              Number(menuNav.style.marginLeft.split("px")[0]) +
              Math.abs(mainContainer1Width) +
              "px";
            slideRight.classList.remove("hidden");
          } else if (marginLeftValue >= 0) {
            menuNav.style.marginLeft = "0px";
            slideLeft.classList.add("hidden");
            slideRight.classList.remove("hidden");
          } else {
            menuNav.style.marginLeft = "0px";
            slideLeft.classList.add("hidden");
            slideRight.classList.remove("hidden");
          }
        } else {
          if (marginRightValue < 0 && !(Math.abs(marginRightValue) < mainContainer1Width)) {
            menuNav.style.marginLeft = 0;
            menuNav.style.marginRight =
              Number(menuNav.style.marginRight.split("px")[0]) +
              Math.abs(mainContainer1Width) +
              "px";
            slideRight.classList.remove("hidden");
          } else if (marginRightValue >= 0) {
            menuNav.style.marginRight = "0px";
            slideLeft.classList.add("hidden");
            slideRight.classList.remove("hidden");
          } else {
            menuNav.style.marginRight = "0px";
            slideLeft.classList.add("hidden");
            slideRight.classList.remove("hidden");
          }
        }
      } else {
        menuNav.style.marginLeft = "0px";
        menuNav.style.marginRight = "0px";
        slideLeft.classList.add("hidden");
      }

      let element = document.querySelector(".main-menu > .slide.open");
      let element1 = document.querySelector(".main-menu > .slide.open >ul");
      if (element) {
        element.classList.remove("open");
      }
      if (element1) {
        element1.style.display = "none";
      }

      slideClick();
    });

    slideRight.addEventListener("click", () => {
      let menuNav = document.querySelector(".main-menu");
      let mainContainer1 = document.querySelector(".main-sidebar");
      let marginLeftValue = Math.ceil(
        Number(window.getComputedStyle(menuNav).marginLeft.split("px")[0])
      );
      let marginRightValue = Math.ceil(
        Number(window.getComputedStyle(menuNav).marginRight.split("px")[0])
      );
      let check = menuNav.scrollWidth - mainContainer1.offsetWidth;
      let mainContainer1Width = mainContainer1.offsetWidth;

      if (menuNav.scrollWidth > mainContainer1.offsetWidth) {
        if (!(document.querySelector("html").getAttribute("dir") === "rtl")) {
          if (Math.abs(check) > Math.abs(marginLeftValue)) {
            menuNav.style.marginRight = 0;
            if (!(Math.abs(check) > Math.abs(marginLeftValue) + mainContainer1Width)) {
              mainContainer1Width = Math.abs(check) - Math.abs(marginLeftValue);
              slideRight.classList.add("hidden");
            }
            menuNav.style.marginLeft =
              Number(menuNav.style.marginLeft.split("px")[0]) -
              Math.abs(mainContainer1Width) +
              "px";
            slideLeft.classList.remove("hidden");
          }
        } else {
          if (Math.abs(check) > Math.abs(marginRightValue)) {
            menuNav.style.marginLeft = 0;
            if (!(Math.abs(check) > Math.abs(marginRightValue) + mainContainer1Width)) {
              mainContainer1Width = Math.abs(check) - Math.abs(marginRightValue);
              slideRight.classList.add("hidden");
            }
            menuNav.style.marginRight =
              Number(menuNav.style.marginRight.split("px")[0]) -
              Math.abs(mainContainer1Width) +
              "px";
            slideLeft.classList.remove("hidden");
          }
        }
      }

      let element = document.querySelector(".main-menu > .slide.open");
      let element1 = document.querySelector(".main-menu > .slide.open >ul");
      if (element) {
        element.classList.remove("open");
      }
      if (element1) {
        element1.style.display = "none";
      }

      slideClick();
    });
  }

  horizontalClickFn() {
    document.querySelectorAll(".slide.has-sub").forEach((element) => {
      element.addEventListener("click", (e) => {
        e.preventDefault();
        if (window.innerWidth >= 992) {
          let ul = element.querySelector("ul");
          if (ul) {
            this.slideToggle(ul);
          }
        }
      });
    });
  }

  doublemenu() {
    document.querySelectorAll(".main-menu > .slide > .side-menu__item").forEach((element) => {
      element.addEventListener("click", (e) => {
        e.preventDefault();
        if (window.innerWidth >= 992) {
          let ul = element.nextElementSibling;
          if (ul) {
            document.querySelectorAll(".main-menu > .slide > .side-menu__item").forEach((el) => {
              if (el !== element) {
                el.parentElement.classList.remove("open");
                el.nextElementSibling?.classList.remove("double-menu-active");
                this.slideUp(el.nextElementSibling);
              }
            });
            
            if (ul.style.display === "block") {
              this.slideUp(ul);
              ul.classList.remove("double-menu-active");
              document.querySelector("html").setAttribute("data-toggled", "double-menu-close");
            } else {
              this.slideDown(ul);
              ul.classList.add("double-menu-active");
              document.querySelector("html").setAttribute("data-toggled", "double-menu-open");
            }
          }
        }
      });
    });
  }

  doubleClickFn(e) {
    e.preventDefault();
    if (window.innerWidth >= 992) {
      let ul = this.nextElementSibling;
      if (ul) {
        document.querySelectorAll(".main-menu > .slide > .side-menu__item").forEach((el) => {
          if (el !== this) {
            el.parentElement.classList.remove("open");
            el.nextElementSibling?.classList.remove("double-menu-active");
            this.slideUp(el.nextElementSibling);
          }
        });
        
        if (ul.style.display === "block") {
          this.slideUp(ul);
          ul.classList.remove("double-menu-active");
          document.querySelector("html").setAttribute("data-toggled", "double-menu-close");
        } else {
          this.slideDown(ul);
          ul.classList.add("double-menu-active");
          document.querySelector("html").setAttribute("data-toggled", "double-menu-open");
        }
      }
    }
  }

  rtlFn() {
    let html = document.querySelector("html");
    if (html.getAttribute("dir") === "rtl") {
      document.querySelectorAll(".slide.has-sub > a").forEach((element) => {
        element.addEventListener("click", (e) => {
          e.preventDefault();
          if (window.innerWidth >= 992) {
            let ul = element.nextElementSibling;
            if (ul) {
              this.slideToggle(ul);
            }
          }
        });
      });
    }
  }

  setupResizeHandler() {
    let resizeTimer;
    window.addEventListener("resize", () => {
      clearTimeout(resizeTimer);
      resizeTimer = setTimeout(() => {
        this.handleResize();
      }, 100);
    });
  }

  handleResize() {
    let html = document.querySelector("html");
    if (window.innerWidth >= 992) {
      if (html.getAttribute("data-nav-layout") === "horizontal") {
        this.checkHoriMenu();
      }
      
      if (html.getAttribute("data-toggled") === "close") {
        html.removeAttribute("data-toggled");
      }
      
      document.querySelector("#responsive-overlay")?.classList.remove("active");
    } else {
      if (html.getAttribute("data-toggled") === "open") {
        html.setAttribute("data-toggled", "close");
      }
      
      if (html.getAttribute("data-nav-layout") === "horizontal") {
        html.setAttribute("data-nav-layout", "vertical");
      }
    }
    
    if ((html.getAttribute("data-nav-style") === "menu-hover" || 
         html.getAttribute("data-nav-style") === "icon-hover") && 
        window.innerWidth >= 992) {
      this.clearNavDropdown();
    }
    
    if (html.getAttribute("data-vertical-style") === "detached" && 
        window.innerWidth >= 992) {
      html.removeAttribute("data-toggled");
    }
    
    if (window.innerWidth < 992) {
      html.setAttribute("data-toggled", "close");
    }
    
    this.poppersInstance.updatePoppers();
  }
}

// Initialize the MenuManager when the DOM is loaded
//document.addEventListener("DOMContentLoaded", () => {
//  new MenuManager();
//});

export default MenuManager;