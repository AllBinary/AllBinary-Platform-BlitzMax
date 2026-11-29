' Generated Code Do Not Modify
' package org.allbinary
' juses

Type ThreedResources Extends JObject

    Method jinit_ThreedResources:ThreedResources()
        Return Self
    End Method
    

    Method add()
    End Method
End Type

Type ThreedResources_S
    Global jinst:ThreedResources_S
    Field threedResources_t:ThreedResources

    Function jc:ThreedResources_S()
        If jinst = Null Then
            jinst = New ThreedResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.threedResources_t = New ThreedResources.jinit_ThreedResources()
    End Method
    

    Function getThreedResources:ThreedResources()
        Return ThreedResources_S.jc().threedResources_t
    End Function
End Type

