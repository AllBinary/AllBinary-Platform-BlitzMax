' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses TableMappingInterface ValidationInterface BasicArrayList CategoryPropertiesInterface Exception CategoryHierarchyInterface AbPath

Interface CategoryInterface Extends TableMappingInterface, ValidationInterface
    Method getChildNodes:BasicArrayList()
    Method addChildProperty:Int(categoryPropertiesInterface_l:CategoryPropertiesInterface)
    Method addChild:Int(categoryInterface_l:CategoryInterface)
    Method removeChild:Int(categoryInterface_l:CategoryInterface)
    Method isLeaf:Int()
    Method getProperties:CategoryPropertiesInterface()
    Method setProperties(categoryPropertiesInterface_l:CategoryPropertiesInterface)
    Method getHierarchy:CategoryHierarchyInterface()
    Method setHierarchy(categoryHierarchyInterface_l:CategoryHierarchyInterface)
    Method getPath:AbPath()
    Method getFilePath:AbPath()
    Method getWebAppPath:AbPath()
    Method getRootFilePath:AbPath()
    Method log()
End Interface

Type CategoryInterface_S
    Global jinst:CategoryInterface_S

    Function jc:CategoryInterface_S()
        If jinst = Null Then
            jinst = New CategoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

