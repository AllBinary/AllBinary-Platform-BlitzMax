' Generated Code Do Not Modify
' package org.allbinary.util
' juses EnumerationUtil Enumeration ABHashtable BasicArrayListS BasicArrayList

Type HashtableUtil Extends JObject
    Field enumerationUtil_HashtableUtil_t:EnumerationUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HashtableUtil()
        Self.enumerationUtil_HashtableUtil_t = EnumerationUtil_S.getInstance()
    End Method

    Method jinit_HashtableUtil:HashtableUtil()
        Self.jfields_HashtableUtil()
        Return Self
    End Method
    

    Method putAll(fromHashtable:ABHashtable, hashtable:ABHashtable)
        Local enumeration_l:Enumeration = fromHashtable.keys()
        Local keyCanBeNull:Object
        Local valueCanBeNull:Object
        #jl1
        While Self.enumerationUtil_HashtableUtil_t.hasMoreElements(enumeration_l)
            keyCanBeNull = Self.enumerationUtil_HashtableUtil_t.nextElement(enumeration_l)
            valueCanBeNull = hashtable.get(keyCanBeNull)
            If valueCanBeNull = Null Then
            Else
                hashtable.put(keyCanBeNull, valueCanBeNull)
            End If
        Wend
    End Method
    

    Method getKeysAsArray:Object[](hashtable:ABHashtable)
        Local objectArray:Object[] = New Object[hashtable.size()]
        Local index:Int = 0
        Local enumeration_l:Enumeration = hashtable.keys()
        #jl2
        While Self.enumerationUtil_HashtableUtil_t.hasMoreElements(enumeration_l)
            JR.asetO(objectArray, JR.postAddI(index, 1), Self.enumerationUtil_HashtableUtil_t.nextElement(enumeration_l))
        Wend
        Return objectArray
    End Method
    

    Method getKeysAsList:BasicArrayList(hashtable:ABHashtable)
        Local list:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(hashtable.size())
        Local enumeration_l:Enumeration = hashtable.keys()
        #jl3
        While Self.enumerationUtil_HashtableUtil_t.hasMoreElements(enumeration_l)
            list.add(Self.enumerationUtil_HashtableUtil_t.nextElement(enumeration_l))
        Wend
        Return list
    End Method
End Type

Type HashtableUtil_S
    Global jinst:HashtableUtil_S
    Field instance:HashtableUtil

    Function jc:HashtableUtil_S()
        If jinst = Null Then
            jinst = New HashtableUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HashtableUtil.jinit_HashtableUtil()
    End Method
    

    Function getInstance:HashtableUtil()
        Return HashtableUtil_S.jc().instance
    End Function
End Type

