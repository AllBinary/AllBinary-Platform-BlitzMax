' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses UserInterface AbeFactory UserEmailEventListenerInterface AbeClientInformationInterface UserEmailEventConfigurationInterface Exception

Type UserEmailEventListenerFactory Extends JObject
    

    Method jinit_UserEmailEventListenerFactory:UserEmailEventListenerFactory()
        Return Self
    End Method
End Type

Type UserEmailEventListenerFactory_S
    Global jinst:UserEmailEventListenerFactory_S

    Function jc:UserEmailEventListenerFactory_S()
        If jinst = Null Then
            jinst = New UserEmailEventListenerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:UserEmailEventListenerInterface(abeClientInformation:AbeClientInformationInterface, userEmailEventConfigurationInterface_l:UserEmailEventConfigurationInterface, userInterface_l:UserInterface)
        Local params:Object[] = New Object[1]
        Local classes:String[] = New String[1]
        classes[0] = "UserInterface"
        params[0] = userInterface_l
        Return UserEmailEventListenerInterface(AbeFactory_S.getInstance().getInstance(abeClientInformation, userEmailEventConfigurationInterface_l.getEventListenerClassPath(), classes, params))
    End Function
End Type

