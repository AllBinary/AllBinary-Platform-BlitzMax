' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses Exception NullUtil

Type CustomMapGeneratorBase Extends JObject

    Method jinit_CustomMapGeneratorBase:CustomMapGeneratorBase()
        Return Self
    End Method
    

    Method copyMapIntoCustomMap()
    End Method
    

    Method getCustomMapArray:Int[][]()
        Return NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY
    End Method
    

    Method getCustomType:Int(column:Int, row:Int, currentType:Int)
        Return -1
    End Method
End Type

Type CustomMapGeneratorBase_S
    Global jinst:CustomMapGeneratorBase_S

    Function jc:CustomMapGeneratorBase_S()
        If jinst = Null Then
            jinst = New CustomMapGeneratorBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

