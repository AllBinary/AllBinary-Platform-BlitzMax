' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses JInteger LogUtil GeographicMapCellTypeFactory RuntimeException SmallIntegerSingletonFactory

Type GeographicMapCellType Extends JObject
    Field logUtil_t:LogUtil
    Field type__GeographicMapCellType:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellType()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GeographicMapCellType:GeographicMapCellType(type_:Int, reset:Int)
        Self.jfields_GeographicMapCellType()
        Self.type__GeographicMapCellType = type_
        If type_ <> JInteger_S.jc().MIN_VALUE Then
            Local geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory = GeographicMapCellTypeFactory(GeographicMapCellTypeFactory_S.getInstance())
            Local geographicMapCellTypeArray:GeographicMapCellType[] = geographicMapCellTypeFactory_l.getGeographicMapCellTypeArray()
            If (geographicMapCellTypeArray[type_] = Null) Or (reset = 1) Then
                geographicMapCellTypeArray[type_] = Self
            Else
                If reset <> -1 Then
                    Throw New RuntimeException.jinit_RuntimeException()
                End If
            End If
        End If
        Return Self
    End Method
    

    Method getType:Int()
        Return Self.type__GeographicMapCellType
    End Method
    

    Method toString:String()
        Return SmallIntegerSingletonFactory_S.getInstance().getAt(Self.type__GeographicMapCellType).toString()
    End Method
End Type

Type GeographicMapCellType_S
    Global jinst:GeographicMapCellType_S
    Field NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY:GeographicMapCellType[]
    Field NULL_GEOGRAPHIC_MAP_CELL_TYPE:GeographicMapCellType

    Function jc:GeographicMapCellType_S()
        If jinst = Null Then
            jinst = New GeographicMapCellType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = New GeographicMapCellType[0]
        Self.NULL_GEOGRAPHIC_MAP_CELL_TYPE = New GeographicMapCellType.jinit_GeographicMapCellType(JInteger_S.jc().MIN_VALUE, 0)
    End Method
End Type

