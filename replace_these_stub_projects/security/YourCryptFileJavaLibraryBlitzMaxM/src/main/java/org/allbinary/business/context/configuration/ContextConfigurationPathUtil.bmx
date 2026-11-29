' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses AbFile Exception AbPath

Type ContextConfigurationPathUtil Extends JObject

    Method jinit_ContextConfigurationPathUtil:ContextConfigurationPathUtil()
        Return Self
    End Method
End Type

Type ContextConfigurationPathUtil_S
    Global jinst:ContextConfigurationPathUtil_S

    Function jc:ContextConfigurationPathUtil_S()
        If jinst = Null Then
            jinst = New ContextConfigurationPathUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getAbFile:AbFile(contextName:String)
        Return Null
    End Function
    

    Function getAbPath:AbPath(contextName:String)
        Return Null
    End Function
    

    Function getPath:String()
        Return ""
    End Function
    

    Function getFileName:String(contextName:String)
        Return ""
    End Function
End Type

