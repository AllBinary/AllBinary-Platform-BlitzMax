' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses Paintable BasicColor

Type TouchButtonsPaintableFactory Extends JObject

    Method jinit_TouchButtonsPaintableFactory:TouchButtonsPaintableFactory()
        Return Self
    End Method
End Type

Type TouchButtonsPaintableFactory_S
    Global jinst:TouchButtonsPaintableFactory_S

    Function jc:TouchButtonsPaintableFactory_S()
        If jinst = Null Then
            jinst = New TouchButtonsPaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:Paintable(basicColor_l:BasicColor)
        Return New Paintable.jinit_Paintable()
    End Function
End Type

