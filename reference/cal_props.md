# Calendar properties

Define calendar properties for grouping schedules under common theme.

## Usage

``` r
cal_props(cal, ...)
```

## Arguments

- cal:

  A
  [`calendar()`](https://dreamrs.github.io/toastui/reference/calendar.md)
  object.

- ...:

  Either named arguments to use as calendar properties or a `data.frame`
  with rows as calendars and columns as properties. See
  <https://nhn.github.io/tui.calendar/latest/CalendarInfo/> for options.

## Value

A `calendar` htmlwidget.

## Examples

``` r
library(toastui)

# Define theme for schedules
calendar(cal_demo_data()[, -c(9, 10, 11)]) %>%
  cal_props(
    list(
      id = "1",
      name = "PERSO",
      color = "lightblue",
      backgroundColor = "purple",
      borderColor = "magenta"
    ),
    list(
      id = "2",
      name = "WORK",
      color = "red",
      backgroundColor = "yellow",
      borderColor = "orange"
    )
  )

  
    
      Today
      
        
      
      
        
      
    
    
  
  


{"x":{"options":{"defaultView":"month","useDetailPopup":true,"useFormPopup":false,"isReadOnly":true,"usageStatistics":false,"calendars":[{"id":"1","name":"PERSO","color":"lightblue","backgroundColor":"purple","borderColor":"magenta"},{"id":"2","name":"WORK","color":"red","backgroundColor":"yellow","borderColor":"orange"}]},"schedules":[{"category":"time","dueDateClass":"","id":"schedule198e1c67c000001","calendarId":"1","title":"Sport","body":"Go to sport every week","recurrenceRule":"Every week","start":"2026-12-05 20:00:00","end":"2026-12-05 22:00:00","location":null},{"category":"time","dueDateClass":"","id":"schedule198e1c67c000002","calendarId":"1","title":"Sport","body":"Go to sport every week","recurrenceRule":"Every week","start":"2026-12-12 20:00:00","end":"2026-12-12 22:00:00","location":null},{"category":"time","dueDateClass":"","id":"schedule198e1c67c000003","calendarId":"1","title":"Sport","body":"Go to sport every week","recurrenceRule":"Every week","start":"2026-12-19 20:00:00","end":"2026-12-19 22:00:00","location":null},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c000004","calendarId":"1","title":"Week-end","body":"Week-end with friends","recurrenceRule":null,"start":"2026-12-12","end":"2026-12-13","location":null},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c000005","calendarId":"2","title":"Project 1","body":"Coding cool stuff","recurrenceRule":null,"start":"2026-12-07","end":"2026-12-08","location":null},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c000006","calendarId":"2","title":"Project 2","body":"Coding cool stuff","recurrenceRule":null,"start":"2026-12-01","end":"2026-12-04","location":null},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c000007","calendarId":"2","title":"Project 3","body":"Coding cool stuff","recurrenceRule":null,"start":"2026-12-29","end":"2026-12-29","location":null},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c000008","calendarId":"3","title":"Training 1","body":"Learn programming","recurrenceRule":null,"start":"2026-12-08","end":"2026-12-11","location":null},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c000009","calendarId":"3","title":"Training 2","body":"Learn programming","recurrenceRule":null,"start":"2026-12-15","end":"2026-12-17","location":null},{"category":"time","dueDateClass":"","id":"schedule198e1c67c00000a","calendarId":"2","title":"Meeting","body":"Meeting with John Smith","recurrenceRule":null,"start":"2026-12-20 14:00:00","end":"2026-12-20 17:00:00","location":null},{"category":"time","dueDateClass":"","id":"schedule198e1c67c00000b","calendarId":"2","title":"Lunch","body":"Lunch with Jane Doe","recurrenceRule":null,"start":"2026-12-24 12:00:00","end":"2026-12-24 14:00:00","location":"Some restaurant"},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c00000c","calendarId":"3","title":"Conference","body":"Cool R conference","recurrenceRule":null,"start":"2026-12-27","end":"2026-12-28","location":"Conference center"},{"category":"allday","dueDateClass":"","id":"schedule198e1c67c00000d","calendarId":"4","title":"Mum birthday","body":"Dont forget!!!","recurrenceRule":null,"start":"2026-12-03","end":"2026-12-03","location":null}],"navigation":false,"events":[],"navigationOptions":{"today_label":"Today","prev_label":"<svg xmlns=\"http://www.w3.org/2000/svg\" viewbox=\"0 0 256 256\" class=\"phosphor-svg\" height=\"1.33em\" fill=\"currentColor\" style=\"vertical-align:-0.25em;\">\n  <path d=\"M164.24,203.76a6,6,0,1,1-8.48,8.48l-80-80a6,6,0,0,1,0-8.48l80-80a6,6,0,0,1,8.48,8.48L88.49,128Z\"><\/path>\n  <title>caret-left-light<\/title>\n<\/svg>","next_label":"<svg xmlns=\"http://www.w3.org/2000/svg\" viewbox=\"0 0 256 256\" class=\"phosphor-svg\" height=\"1.33em\" fill=\"currentColor\" style=\"vertical-align:-0.25em;\">\n  <path d=\"M180.24,132.24l-80,80a6,6,0,0,1-8.48-8.48L167.51,128,91.76,52.24a6,6,0,0,1,8.48-8.48l80,80A6,6,0,0,1,180.24,132.24Z\"><\/path>\n  <title>caret-right-light<\/title>\n<\/svg>","class":" bttn-bordered bttn-sm bttn-primary","fmt_date":"YYYY-MM-DD","sep_date":" ~ "}},"evals":[],"jsHooks":[]}
```
