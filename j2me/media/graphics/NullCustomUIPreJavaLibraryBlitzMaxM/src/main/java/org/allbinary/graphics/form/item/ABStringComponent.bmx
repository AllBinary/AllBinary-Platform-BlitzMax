' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses BasicColorFactory BasicColor

Type ABStringComponent Extends JObject
    

    Method getBackgroundBasicColor:BasicColor()
        Return BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method jinit_ABStringComponent:ABStringComponent(backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Return Self
    End Method
    

    Method getForegroundBasicColor:BasicColor()
        Return BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method setForegroundBasicColor(foregroundBasicColor:BasicColor)
    End Method
End Type

Type ABStringComponent_S
    Global jinst:ABStringComponent_S
    Field NULL_STRING_COMPONENT:ABStringComponent

    Function jc:ABStringComponent_S()
        If jinst = Null Then
            jinst = New ABStringComponent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_STRING_COMPONENT = New ABStringComponent.jinit_ABStringComponent(BasicColorFactory_S.getInstance().BLACK, BasicColorFactory_S.getInstance().WHITE)
    End Method
End Type

