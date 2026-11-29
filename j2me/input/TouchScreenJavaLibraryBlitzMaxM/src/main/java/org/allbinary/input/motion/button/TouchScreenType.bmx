' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses

Type TouchScreenType Extends JObject
    Field name_TouchScreenType:String
    

    Method jinit_TouchScreenType:TouchScreenType(name:String)
        Self.name_TouchScreenType = name
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_TouchScreenType
    End Method
    

    Method toString:String()
        Return Self.getName()
    End Method
End Type

Type TouchScreenType_S
    Global jinst:TouchScreenType_S

    Function jc:TouchScreenType_S()
        If jinst = Null Then
            jinst = New TouchScreenType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

