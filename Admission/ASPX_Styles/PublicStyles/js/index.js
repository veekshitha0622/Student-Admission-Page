 $(window).load(function(){        
   $('#myModal').modal('show');
    });


    wow = new WOW(
      {
        boxClass:     'wow',      // default
        animateClass: 'animated', // default
        offset:       0,          // default
        mobile:       true,       
        live:         true        // default
      }
    )
  wow.init();