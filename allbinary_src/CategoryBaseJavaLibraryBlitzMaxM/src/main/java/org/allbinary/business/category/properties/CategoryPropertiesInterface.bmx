' Generated Code Do Not Modify
' package org.allbinary.business.category.properties
' juses TableMappingInterface ValidationInterface AbPath Exception CategoryHierarchyInterface

Interface CategoryPropertiesInterface Extends TableMappingInterface, ValidationInterface
    Method setValue(value:String)
    Method getValue:String()
    Method getWebAppPath:AbPath()
    Method getPath:AbPath(categoryHierarchyInterface_l:CategoryHierarchyInterface)
    Method getFileName:String()
    Method isRoot:Int()
    Method isRealRoot:Int()
End Interface

Type CategoryPropertiesInterface_S
    Global jinst:CategoryPropertiesInterface_S

    Function jc:CategoryPropertiesInterface_S()
        If jinst = Null Then
            jinst = New CategoryPropertiesInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

