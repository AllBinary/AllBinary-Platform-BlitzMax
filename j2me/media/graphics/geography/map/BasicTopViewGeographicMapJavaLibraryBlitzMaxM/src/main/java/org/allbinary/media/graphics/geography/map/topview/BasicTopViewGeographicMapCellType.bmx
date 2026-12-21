' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.topview
' juses LogUtil BasicArrayListS BasicArrayList JInteger GeographicMapCellTypeFactory RaceTrackGeographicMapCellType GeographicMapCellType StringMaker CommonSeps

Type BasicTopViewGeographicMapCellType Extends JObject
    Field logUtil_t:LogUtil
    Field name:String
    Field cost:Int
    Field types_BasicTopViewGeographicMapCellType:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTopViewGeographicMapCellType()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicTopViewGeographicMapCellType:BasicTopViewGeographicMapCellType(name:String, types:BasicArrayList, cost:Int)
        Self.jfields_BasicTopViewGeographicMapCellType()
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
            If GeographicMapCellType(JR.agetO(GeographicMapCellTypeFactory_S.getInstance().getGeographicMapCellTypeArray(), type_)) = Null Then
                New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType(name, type_, cost, 0)
            Else
            End If
            typeArray[index] = type_
                index :+ 1
            Wend
        End If
        Self.name = name
        Self.cost = cost
        Self.types_BasicTopViewGeographicMapCellType = typeArray
        Return Self
    End Method
    

    Method isType:Int(type_:GeographicMapCellType)
        Return Self.hasType(type_.getType())
    End Method
    

    Method hasType:Int(type_:Int)
        Local size:Int = Self.types_BasicTopViewGeographicMapCellType.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            If Self.types_BasicTopViewGeographicMapCellType[index] = type_ Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
    

    Method getTypes:Int[]()
        Return Self.types_BasicTopViewGeographicMapCellType
    End Method
    

    Method toString:String()
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.types_BasicTopViewGeographicMapCellType.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            stringMaker_l.appendint(Self.types_BasicTopViewGeographicMapCellType[index]).append(CommonSeps_S.getInstance().COMMA)
                index :+ 1
            Wend
        End If
        Return stringMaker_l.toString()
    End Method
End Type

Type BasicTopViewGeographicMapCellType_S
    Global jinst:BasicTopViewGeographicMapCellType_S

    Function jc:BasicTopViewGeographicMapCellType_S()
        If jinst = Null Then
            jinst = New BasicTopViewGeographicMapCellType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createType:BasicTopViewGeographicMapCellType(name:String, type_:Int, cost:Int)
        Local types:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(1)
        types.add(New JInteger.jinit_JInteger(type_))
        Return New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(name, types, cost)
    End Function
End Type

