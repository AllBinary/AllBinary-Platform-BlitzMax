' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses AllBinaryEventObject BasicColorFactory BasicColor

Type ColorChangeEvent Extends AllBinaryEventObject
    Field basicColor_ColorChangeEvent_t:BasicColor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorChangeEvent()
        Self.basicColor_ColorChangeEvent_t = BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method jinit_ColorChangeEvent:ColorChangeEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.jfields_ColorChangeEvent()
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_ColorChangeEvent_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_ColorChangeEvent_t
    End Method
End Type

Type ColorChangeEvent_S
    Global jinst:ColorChangeEvent_S

    Function jc:ColorChangeEvent_S()
        If jinst = Null Then
            jinst = New ColorChangeEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

