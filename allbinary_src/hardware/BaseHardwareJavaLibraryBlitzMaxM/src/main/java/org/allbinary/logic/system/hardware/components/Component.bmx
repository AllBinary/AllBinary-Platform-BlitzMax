' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components
' juses

Type Component Extends JObject
    Field name_Component:String
    

    Method jinit_Component:Component(componentName:String)
        Self.name_Component = componentName
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_Component
    End Method
End Type

Type Component_S
    Global jinst:Component_S

    Function jc:Component_S()
        If jinst = Null Then
            jinst = New Component_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

