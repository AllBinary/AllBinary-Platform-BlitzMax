' Generated Code Do Not Modify
' package org.allbinary.util
' juses BasicArrayListS ForcedLogUtil

Type ImmutableBasicArrayList Extends BasicArrayListS
    Field name_ImmutableBasicArrayList:String
    

    Method jinit_ImmutableBasicArrayList:ImmutableBasicArrayList(name:String, size:Int)
        Self.jinit_BasicArrayListS(size)
        Self.name_ImmutableBasicArrayList = name
        Return Self
    End Method
    

    Method add:Int(e:Object)
        ForcedLogUtil_S.log(Self.name_ImmutableBasicArrayList, Self)
        Return True
    End Method
    

    Method addAt(index:Int, element:Object)
        ForcedLogUtil_S.log(Self.name_ImmutableBasicArrayList, Self)
    End Method
    

    Method toString:String()
        Return Self.name_ImmutableBasicArrayList
    End Method
End Type

Type ImmutableBasicArrayList_S
    Global jinst:ImmutableBasicArrayList_S

    Function jc:ImmutableBasicArrayList_S()
        If jinst = Null Then
            jinst = New ImmutableBasicArrayList_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

