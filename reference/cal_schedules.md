# Add schedules to calendar

Add schedules to calendar

## Usage

``` r
cal_schedules(cal, ...)
```

## Arguments

- cal:

  A `calendar` htmlwidget.

- ...:

  Either named arguments to use as schedule properties or a `data.frame`
  with rows as schedules and columns as properties. See
  <https://nhn.github.io/tui.calendar/latest/EventObject/> for options.

## Value

A `calendar` htmlwidget.

## Examples

``` r
# Add schedule data from a data.frame
ex_data <- cal_demo_data()
calendar() %>%
  cal_schedules(ex_data)

  
    
      Today
      
        
      
      
        
      
    
    
  
  


{"x":{"options":{"defaultView":"month","useDetailPopup":true,"useFormPopup":false,"isReadOnly":true,"usageStatistics":false},"schedules":[{"category":"time","dueDateClass":"","id":"schedule189d1c1f900000e","calendarId":"1","title":"Sport","body":"Go to sport every week","recurrenceRule":"Every week","start":"2026-12-05 20:00:00","end":"2026-12-05 22:00:00","location":null,"backgroundColor":null,"color":null,"borderColor":null},{"category":"time","dueDateClass":"","id":"schedule189d1c1f900000f","calendarId":"1","title":"Sport","body":"Go to sport every week","recurrenceRule":"Every week","start":"2026-12-12 20:00:00","end":"2026-12-12 22:00:00","location":null,"backgroundColor":null,"color":null,"borderColor":null},{"category":"time","dueDateClass":"","id":"schedule189d1c1f9000010","calendarId":"1","title":"Sport","body":"Go to sport every week","recurrenceRule":"Every week","start":"2026-12-19 20:00:00","end":"2026-12-19 22:00:00","location":null,"backgroundColor":null,"color":null,"borderColor":null},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f9000011","calendarId":"1","title":"Week-end","body":"Week-end with friends","recurrenceRule":null,"start":"2026-12-12","end":"2026-12-13","location":null,"backgroundColor":null,"color":null,"borderColor":null},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f9000012","calendarId":"2","title":"Project 1","body":"Coding cool stuff","recurrenceRule":null,"start":"2026-12-07","end":"2026-12-08","location":null,"backgroundColor":"#5E81AC","color":"white","borderColor":"#5E81AC"},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f9000013","calendarId":"2","title":"Project 2","body":"Coding cool stuff","recurrenceRule":null,"start":"2026-12-01","end":"2026-12-04","location":null,"backgroundColor":"#5E81AC","color":"white","borderColor":"#5E81AC"},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f9000014","calendarId":"2","title":"Project 3","body":"Coding cool stuff","recurrenceRule":null,"start":"2026-12-29","end":"2026-12-29","location":null,"backgroundColor":"#5E81AC","color":"white","borderColor":"#5E81AC"},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f9000015","calendarId":"3","title":"Training 1","body":"Learn programming","recurrenceRule":null,"start":"2026-12-08","end":"2026-12-11","location":null,"backgroundColor":null,"color":null,"borderColor":null},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f9000016","calendarId":"3","title":"Training 2","body":"Learn programming","recurrenceRule":null,"start":"2026-12-15","end":"2026-12-17","location":null,"backgroundColor":null,"color":null,"borderColor":null},{"category":"time","dueDateClass":"","id":"schedule189d1c1f9000017","calendarId":"2","title":"Meeting","body":"Meeting with John Smith","recurrenceRule":null,"start":"2026-12-20 14:00:00","end":"2026-12-20 17:00:00","location":null,"backgroundColor":null,"color":null,"borderColor":null},{"category":"time","dueDateClass":"","id":"schedule189d1c1f9000018","calendarId":"2","title":"Lunch","body":"Lunch with Jane Doe","recurrenceRule":null,"start":"2026-12-24 12:00:00","end":"2026-12-24 14:00:00","location":"Some restaurant","backgroundColor":null,"color":null,"borderColor":null},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f9000019","calendarId":"3","title":"Conference","body":"Cool R conference","recurrenceRule":null,"start":"2026-12-27","end":"2026-12-28","location":"Conference center","backgroundColor":null,"color":null,"borderColor":null},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f900001a","calendarId":"4","title":"Mum birthday","body":"Dont forget!!!","recurrenceRule":null,"start":"2026-12-03","end":"2026-12-03","location":null,"backgroundColor":"#FAFAFA","color":"#FF0000","borderColor":"#FF0000"}],"navigation":false,"events":[],"navigationOptions":{"today_label":"Today","prev_label":"<svg xmlns=\"http://www.w3.org/2000/svg\" viewbox=\"0 0 256 256\" class=\"phosphor-svg\" height=\"1.33em\" fill=\"currentColor\" style=\"vertical-align:-0.25em;\">\n  <path d=\"M164.24,203.76a6,6,0,1,1-8.48,8.48l-80-80a6,6,0,0,1,0-8.48l80-80a6,6,0,0,1,8.48,8.48L88.49,128Z\"><\/path>\n  <title>caret-left-light<\/title>\n<\/svg>","next_label":"<svg xmlns=\"http://www.w3.org/2000/svg\" viewbox=\"0 0 256 256\" class=\"phosphor-svg\" height=\"1.33em\" fill=\"currentColor\" style=\"vertical-align:-0.25em;\">\n  <path d=\"M180.24,132.24l-80,80a6,6,0,0,1-8.48-8.48L167.51,128,91.76,52.24a6,6,0,0,1,8.48-8.48l80,80A6,6,0,0,1,180.24,132.24Z\"><\/path>\n  <title>caret-right-light<\/title>\n<\/svg>","class":" bttn-bordered bttn-sm bttn-primary","fmt_date":"YYYY-MM-DD","sep_date":" ~ "}},"evals":[],"jsHooks":[]}
# Or add item by item
calendar() %>%
  cal_schedules(
    title = "R - introduction",
    body = "What is R?",
    start = format(Sys.Date(), "%Y-%m-03 08:00:00"),
    end = format(Sys.Date(), "%Y-%m-03 12:00:00"),
    category = "time"
  ) %>%
  cal_schedules(
    title = "R - visualisation",
    body = "With ggplot2",
    start = format(Sys.Date(), "%Y-%m-05 08:00:00"),
    end = format(Sys.Date(), "%Y-%m-05 12:00:00"),
    category = "time"
  ) %>%
  cal_schedules(
    title = "Build first package",
    body = "Build first package",
    start = format(Sys.Date(), "%Y-%m-12"),
    end = format(Sys.Date(), "%Y-%m-18"),
    category = "allday"
  ) %>%
  cal_schedules(
    title = "Lunch",
    body = "With friends",
    start = format(Sys.Date(), "%Y-%m-15 12:00:00"),
    end = format(Sys.Date(), "%Y-%m-15 14:00:00"),
    category = "time"
  )

  
    
      Today
      
        
      
      
        
      
    
    
  
  


{"x":{"options":{"defaultView":"month","useDetailPopup":true,"useFormPopup":false,"isReadOnly":true,"usageStatistics":false},"schedules":[{"category":"time","dueDateClass":"","id":"schedule189d1c1f900001b","calendarId":"1","title":"R - introduction","body":"What is R?","start":"2026-12-03 08:00:00","end":"2026-12-03 12:00:00"},{"category":"time","dueDateClass":"","id":"schedule189d1c1f900001c","calendarId":"1","title":"R - visualisation","body":"With ggplot2","start":"2026-12-05 08:00:00","end":"2026-12-05 12:00:00"},{"category":"allday","dueDateClass":"","id":"schedule189d1c1f900001d","calendarId":"1","title":"Build first package","body":"Build first package","start":"2026-12-12","end":"2026-12-18"},{"category":"time","dueDateClass":"","id":"schedule189d1c1f900001e","calendarId":"1","title":"Lunch","body":"With friends","start":"2026-12-15 12:00:00","end":"2026-12-15 14:00:00"}],"navigation":false,"events":[],"navigationOptions":{"today_label":"Today","prev_label":"<svg xmlns=\"http://www.w3.org/2000/svg\" viewbox=\"0 0 256 256\" class=\"phosphor-svg\" height=\"1.33em\" fill=\"currentColor\" style=\"vertical-align:-0.25em;\">\n  <path d=\"M164.24,203.76a6,6,0,1,1-8.48,8.48l-80-80a6,6,0,0,1,0-8.48l80-80a6,6,0,0,1,8.48,8.48L88.49,128Z\"><\/path>\n  <title>caret-left-light<\/title>\n<\/svg>","next_label":"<svg xmlns=\"http://www.w3.org/2000/svg\" viewbox=\"0 0 256 256\" class=\"phosphor-svg\" height=\"1.33em\" fill=\"currentColor\" style=\"vertical-align:-0.25em;\">\n  <path d=\"M180.24,132.24l-80,80a6,6,0,0,1-8.48-8.48L167.51,128,91.76,52.24a6,6,0,0,1,8.48-8.48l80,80A6,6,0,0,1,180.24,132.24Z\"><\/path>\n  <title>caret-right-light<\/title>\n<\/svg>","class":" bttn-bordered bttn-sm bttn-primary","fmt_date":"YYYY-MM-DD","sep_date":" ~ "}},"evals":[],"jsHooks":[]}
```
