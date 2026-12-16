' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses IndexedBasicArrayListCache LogUtil BasicArrayListUtil BasicArrayList Exception StringMaker

Type KeylessBasicArrayListCache Extends IndexedBasicArrayListCache
    Field logUtil_t:LogUtil
    Field basicArrayListUtil_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeylessBasicArrayListCache()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicArrayListUtil_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_KeylessBasicArrayListCache:KeylessBasicArrayListCache()
        Self.jinit_IndexedBasicArrayListCache()
        Self.jfields_KeylessBasicArrayListCache()
        Return Self
    End Method
    

    Method get:BasicArrayList()
        Try
            If Self.index >= Self.list_t.size() Then
                Self.addDefault()
            End If
            Local list:BasicArrayList = BasicArrayList(Self.getAt(JR.postAddI(Self.index, 1)))
            Return list
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.GET, e)
            Return Self.basicArrayListUtil_t.getImmutableInstance()
        End Try
        Return Null
    End Method
    

    Method clear()
        Super.clear()
        Local basicArrayList_l:BasicArrayList
        If 1 Then
            Local index:Int = Self.list_t.size() - 1
            #jl1
            While index >= 0
            basicArrayList_l = (BasicArrayList(Self.list_t.objectArray[index]))
            basicArrayList_l.clear()
                index :- 1
            Wend
        End If
    End Method
    

    Method log:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("S: ")
        stringBuffer.appendint(Self.list_t.size())
        Local S_LABEL:String = " s: "
        Local basicArrayList_l:BasicArrayList
        If 1 Then
            Local index:Int = Self.list_t.size() - 1
            #jl2
            While index >= 0
            stringBuffer.append(S_LABEL)
            basicArrayList_l = (BasicArrayList(Self.list_t.objectArray[index]))
            stringBuffer.appendint(basicArrayList_l.size())
                index :- 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type KeylessBasicArrayListCache_S
    Global jinst:KeylessBasicArrayListCache_S

    Function jc:KeylessBasicArrayListCache_S()
        If jinst = Null Then
            jinst = New KeylessBasicArrayListCache_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

