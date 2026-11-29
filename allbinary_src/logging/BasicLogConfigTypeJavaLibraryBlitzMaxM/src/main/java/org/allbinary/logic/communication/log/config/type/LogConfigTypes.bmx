' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses BasicArrayListD BasicArrayList

Type LogConfigTypes Extends JObject
    

    Method jinit_LogConfigTypes:LogConfigTypes()
        Return Self
    End Method
End Type

Type LogConfigTypes_S
    Global jinst:LogConfigTypes_S
    Field LOGGING:BasicArrayList

    Function jc:LogConfigTypes_S()
        If jinst = Null Then
            jinst = New LogConfigTypes_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.LOGGING = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
End Type

