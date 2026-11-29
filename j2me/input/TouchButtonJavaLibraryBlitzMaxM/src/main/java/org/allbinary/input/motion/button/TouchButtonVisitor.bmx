' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonInput Exception

Type TouchButtonVisitor Extends JObject

    Method jinit_TouchButtonVisitor:TouchButtonVisitor()
        Return Self
    End Method
    

    Method process(touchButtonInput_l:TouchButtonInput, string__l:String)
    End Method
End Type

Type TouchButtonVisitor_S
    Global jinst:TouchButtonVisitor_S

    Function jc:TouchButtonVisitor_S()
        If jinst = Null Then
            jinst = New TouchButtonVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

