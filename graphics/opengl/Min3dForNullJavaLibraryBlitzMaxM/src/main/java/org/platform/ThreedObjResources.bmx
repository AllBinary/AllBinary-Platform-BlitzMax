' Generated Code Do Not Modify
' package org.platform
' juses StdUtil ABHashtable

Type ThreedObjResources Extends JObject
    Field hashtable_t:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThreedObjResources()
        Self.hashtable_t = StdUtil_S.getInstance().createHashtable()
    End Method

    Method jinit_ThreedObjResources:ThreedObjResources()
        Self.jfields_ThreedObjResources()
        Return Self
    End Method
    

    Method get:String(resourceName:String)
        Local resourceName2:String = String(Self.hashtable_t.get(resourceName))
        If resourceName2 <> Null Then
            Return resourceName2
        End If
        Return resourceName
    End Method
End Type

Type ThreedObjResources_S
    Global jinst:ThreedObjResources_S
    Field instance:ThreedObjResources

    Function jc:ThreedObjResources_S()
        If jinst = Null Then
            jinst = New ThreedObjResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThreedObjResources.jinit_ThreedObjResources()
    End Method
    

    Function getInstance:ThreedObjResources()
        Return ThreedObjResources_S.jc().instance
    End Function
End Type

