' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses TableMappingInterface ContextConfigurationInterface StdUtil HashMap ContextConfigurationData Exception BasicArrayListD BasicArrayList

Type ContextConfigurationTableMapping Extends JObject Implements TableMappingInterface
    Field contextConfigurationInterface_ContextConfigurationTableMapping_t:ContextConfigurationInterface
    

    Method jinit_ContextConfigurationTableMapping:ContextConfigurationTableMapping(contextConfigurationInterface_l:ContextConfigurationInterface)
        Self.contextConfigurationInterface_ContextConfigurationTableMapping_t = contextConfigurationInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Return hashMap_l
    End Method
    

    Method getKey:Object()
        Return ContextConfigurationData_S.getInstance().NAME
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Return vector
    End Method
End Type

Type ContextConfigurationTableMapping_S
    Global jinst:ContextConfigurationTableMapping_S

    Function jc:ContextConfigurationTableMapping_S()
        If jinst = Null Then
            jinst = New ContextConfigurationTableMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

