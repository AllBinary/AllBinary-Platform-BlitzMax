' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.platform
' juses BasicArrayListS BasicArrayList SmallIntegerSingletonFactory JInteger GeographicMapCellType

Type BasicPlatormGeographicMapCellType Extends JObject
    Field types_BasicPlatormGeographicMapCellType:Int[]
    

    Method jinit_BasicPlatormGeographicMapCellType:BasicPlatormGeographicMapCellType(types:BasicArrayList)
        Local size:Int = types.size()
        Local typeArray:Int[] = New Int[size]
        Local typeAsInteger:JInteger
        Local type_:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            typeAsInteger = (JInteger(types.get(index)))
            type_ = typeAsInteger.intValue()
            New GeographicMapCellType.jinit_GeographicMapCellType(type_, 0)
            typeArray[index] = type_
                index :+ 1
            Wend
        End If
        Self.types_BasicPlatormGeographicMapCellType = typeArray
        Return Self
    End Method
    

    Method isType:Int(type_:GeographicMapCellType)
        Return Self.hasType(type_.getType())
    End Method
    

    Method hasType:Int(type_:Int)
        Local size:Int = Self.types_BasicPlatormGeographicMapCellType.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            If Self.types_BasicPlatormGeographicMapCellType[index] = type_ Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
End Type

Type BasicPlatormGeographicMapCellType_S
    Global jinst:BasicPlatormGeographicMapCellType_S

    Function jc:BasicPlatormGeographicMapCellType_S()
        If jinst = Null Then
            jinst = New BasicPlatormGeographicMapCellType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createType:BasicPlatormGeographicMapCellType(type_:Int)
        Local types:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(1)
        types.add(SmallIntegerSingletonFactory_S.getInstance().getAt(type_))
        Local basicPlatormGeographicMapCellType_l:BasicPlatormGeographicMapCellType = New BasicPlatormGeographicMapCellType.jinit_BasicPlatormGeographicMapCellType(types)
        Return basicPlatormGeographicMapCellType_l
    End Function
End Type

