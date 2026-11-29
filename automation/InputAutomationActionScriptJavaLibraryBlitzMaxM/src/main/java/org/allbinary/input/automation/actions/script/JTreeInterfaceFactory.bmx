' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script
' juses JTreeInterface

Type JTreeInterfaceFactory Extends JObject
    Field jTreeInterface_JTreeInterfaceFactory_t:JTreeInterface

    Method jinit_JTreeInterfaceFactory:JTreeInterfaceFactory()
        Return Self
    End Method
    

    Method set(jTreeInterface_l:JTreeInterface)
        Self.jTreeInterface_JTreeInterfaceFactory_t = jTreeInterface_l
    End Method
    

    Method getJTreeInterface:JTreeInterface()
        Return Self.jTreeInterface_JTreeInterfaceFactory_t
    End Method
End Type

Type JTreeInterfaceFactory_S
    Global jinst:JTreeInterfaceFactory_S
    Field instance:JTreeInterfaceFactory

    Function jc:JTreeInterfaceFactory_S()
        If jinst = Null Then
            jinst = New JTreeInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New JTreeInterfaceFactory.jinit_JTreeInterfaceFactory()
    End Method
    

    Function getInstance:JTreeInterfaceFactory()
        Return JTreeInterfaceFactory_S.jc().instance
    End Function
End Type

