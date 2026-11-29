' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses LogUtil GeographicMapCellType RuntimeException

Type GeographicMapCellTypeFactory Extends JObject
    Field logUtil_t:LogUtil
    Field geographicMapCellTypeArray_GeographicMapCellTypeFactory:GeographicMapCellType[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellTypeFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.geographicMapCellTypeArray_GeographicMapCellTypeFactory = New GeographicMapCellType[512]
    End Method

    Method jinit_GeographicMapCellTypeFactory:GeographicMapCellTypeFactory()
        Self.jfields_GeographicMapCellTypeFactory()
        Return Self
    End Method
    

    Method get:GeographicMapCellType(type_:Int)
        Return Self.geographicMapCellTypeArray_GeographicMapCellTypeFactory[type_]
    End Method
    

    Method getGeographicMapCellTypeArray:GeographicMapCellType[]()
        Return Self.geographicMapCellTypeArray_GeographicMapCellTypeFactory
    End Method
    

    Method getStartType:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getEndType:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getEmptyType:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isPath:Int(cellType:GeographicMapCellType)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type GeographicMapCellTypeFactory_S
    Global jinst:GeographicMapCellTypeFactory_S
    Field instance:GeographicMapCellTypeFactory

    Function jc:GeographicMapCellTypeFactory_S()
        If jinst = Null Then
            jinst = New GeographicMapCellTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GeographicMapCellTypeFactory.jinit_GeographicMapCellTypeFactory()
    End Method
    

    Function getInstance:GeographicMapCellTypeFactory()
        Return GeographicMapCellTypeFactory_S.jc().instance
    End Function
End Type

