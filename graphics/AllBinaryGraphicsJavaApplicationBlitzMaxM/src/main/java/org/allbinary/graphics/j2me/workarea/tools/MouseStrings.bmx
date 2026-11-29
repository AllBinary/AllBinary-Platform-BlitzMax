' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses CommonSeps

Type MouseStrings Extends JObject
    Field MOUSE_PRESSED:String
    Field MOUSE_RELEASED:String
    Field MOUSE_CLICKED:String
    Field MOUSE_DRAGGED:String
    Field MOUSE_MOVED:String
    Field MOUSE_PRESSED_LABEL:String
    Field MOUSE_RELEASED_LABEL:String
    Field MOUSE_CLICKED_LABEL:String
    Field MOUSE_DRAGGED_LABEL:String
    Field MOUSE_MOVED_LABEL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MouseStrings()
        Self.MOUSE_PRESSED = "mousePressed"
        Self.MOUSE_RELEASED = "mouseReleased"
        Self.MOUSE_CLICKED = "mouseClicked"
        Self.MOUSE_DRAGGED = "mouseDragged"
        Self.MOUSE_MOVED = "mouseMoved"
        Self.MOUSE_PRESSED_LABEL = "MousePressed" + CommonSeps_S.getInstance().COLON_SEP
        Self.MOUSE_RELEASED_LABEL = "MouseReleased" + CommonSeps_S.getInstance().COLON_SEP
        Self.MOUSE_CLICKED_LABEL = "MouseClicked" + CommonSeps_S.getInstance().COLON_SEP
        Self.MOUSE_DRAGGED_LABEL = "MouseDragged" + CommonSeps_S.getInstance().COLON_SEP
        Self.MOUSE_MOVED_LABEL = "MouseMoved" + CommonSeps_S.getInstance().COLON_SEP
    End Method

    Method jinit_MouseStrings:MouseStrings()
        Self.jfields_MouseStrings()
        Return Self
    End Method
End Type

Type MouseStrings_S
    Global jinst:MouseStrings_S
    Field instance:MouseStrings

    Function jc:MouseStrings_S()
        If jinst = Null Then
            jinst = New MouseStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MouseStrings.jinit_MouseStrings()
    End Method
    

    Function getInstance:MouseStrings()
        Return MouseStrings_S.jc().instance
    End Function
End Type

