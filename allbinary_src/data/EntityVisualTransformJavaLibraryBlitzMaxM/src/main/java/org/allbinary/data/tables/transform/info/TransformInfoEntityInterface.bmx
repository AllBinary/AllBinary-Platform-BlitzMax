' Generated Code Do Not Modify
' package org.allbinary.data.tables.transform.info
' juses BasicDataTableInterface TransformInfoInterface HashMap PageContext Exception BasicArrayList

Interface TransformInfoEntityInterface Extends BasicDataTableInterface
    Method get:TransformInfoInterface(name:String, propertiesHashMap:HashMap, pageContext_l:PageContext)
    Method getObjectConfigs:BasicArrayList(storeName:String)
    Method getNames:BasicArrayList(storeName:String)
    Method delete_(name:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type TransformInfoEntityInterface_S
    Global jinst:TransformInfoEntityInterface_S

    Function jc:TransformInfoEntityInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

