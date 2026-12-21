' Generated Code Do Not Modify
' package org.allbinary.util
' juses ArrayUtil StringMaker CommonLabels IndexOutOfBoundsException JSystem BasicArrayListS CommonSeps

Type BasicArrayList Extends JObject
    Field arrayUtil_BasicArrayList_t:ArrayUtil
    Field objectArray:Object[]
    Field currentIndex_BasicArrayList:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicArrayList()
        Self.arrayUtil_BasicArrayList_t = ArrayUtil_S.getInstance()
        Self.currentIndex_BasicArrayList = 0
    End Method
    

    Method jinit_BasicArrayList:BasicArrayList(objectArray:Object[])
        Self.jfields_BasicArrayList()
        Self.objectArray = objectArray
        Return Self
    End Method
    

    Method addAt(index:Int, element:Object)
        If (index > Self.currentIndex_BasicArrayList) Or (index < 0) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(CommonLabels_S.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(BasicArrayList_S.jc().SIZE)
            stringBuffer.appendint(Self.currentIndex_BasicArrayList)
            Throw New IndexOutOfBoundsException.jinit_IndexOutOfBoundsException(stringBuffer.toString())
        End If
        Self.ensureCapacity(Self.currentIndex_BasicArrayList + 1)
        JSystem_S.arraycopy(Self.objectArray, index, Self.objectArray, index + 1, Self.currentIndex_BasicArrayList - index)
        Self.objectArray[index] = element
        Self.currentIndex_BasicArrayList :+ 1
    End Method
    

    Method add:Int(anyType:Object)
        Self.ensureCapacity(Self.currentIndex_BasicArrayList + 1)
        JR.asetO(Self.objectArray, JR.postAddI(Self.currentIndex_BasicArrayList, 1), anyType)
        Return True
    End Method
    

    Method removeAt:Object(index:Int)
        If index >= Self.currentIndex_BasicArrayList Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(CommonLabels_S.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(BasicArrayList_S.jc().SIZE)
            stringBuffer.appendint(Self.currentIndex_BasicArrayList)
            Throw New IndexOutOfBoundsException.jinit_IndexOutOfBoundsException(stringBuffer.toString())
        End If
        Local oldValue:Object = Self.objectArray[index]
        Local numMoved:Int = (Self.currentIndex_BasicArrayList - index) - 1
        If numMoved > 0 Then
            JSystem_S.arraycopy(Self.objectArray, index + 1, Self.objectArray, index, numMoved)
        End If
        JR.asetO(Self.objectArray, JR.preAddI(Self.currentIndex_BasicArrayList, -1), Null)
        Return oldValue
    End Method
    

    Method remove:Int(anyType:Object)
        If anyType = Null Then
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < Self.currentIndex_BasicArrayList
                If Self.objectArray[index] = Null Then
                    Local numMoved:Int = (Self.currentIndex_BasicArrayList - index) - 1
                    If numMoved > 0 Then
                        JSystem_S.arraycopy(Self.objectArray, index + 1, Self.objectArray, index, numMoved)
                    End If
                    JR.asetO(Self.objectArray, JR.preAddI(Self.currentIndex_BasicArrayList, -1), Null)
                    Return True
                End If
                    index :+ 1
                Wend
            End If
        Else
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < Self.currentIndex_BasicArrayList
                If (anyType = Self.objectArray[index]) Or anyType.equals(Self.objectArray[index]) Then
                    Local numMoved:Int = (Self.currentIndex_BasicArrayList - index) - 1
                    If numMoved > 0 Then
                        JSystem_S.arraycopy(Self.objectArray, index + 1, Self.objectArray, index, numMoved)
                    End If
                    JR.asetO(Self.objectArray, JR.preAddI(Self.currentIndex_BasicArrayList, -1), Null)
                    Return True
                End If
                    index :+ 1
                Wend
            End If
        End If
        Return False
    End Method
    

    Method removeAll2:Int(list:BasicArrayList)
        Local result:Int = True
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            If Self.remove(list.get(index)) Then
            Else
                result = False
            End If
                index :+ 1
            Wend
        End If
        Return result
    End Method
    

    Method addAll2:Int(list:BasicArrayList)
        Self.ensureCapacity(Self.currentIndex_BasicArrayList + list.currentIndex_BasicArrayList)
        Local listSize:Int = list.currentIndex_BasicArrayList
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < listSize
            JR.asetO(Self.objectArray, JR.postAddI(Self.currentIndex_BasicArrayList, 1), list.objectArray[index])
                index :+ 1
            Wend
        End If
        Return True
    End Method
    

    Method addAllList:Int(list:BasicArrayList)
        Local newObjectArray:Object[] = list.toArray()
        Return Self.addAll(newObjectArray)
    End Method
    

    Method addAll:Int(newObjectArray:Object[])
        Local numSize:Int = newObjectArray.Length
        Self.ensureCapacity(Self.currentIndex_BasicArrayList + numSize)
        JSystem_S.arraycopy(newObjectArray, 0, Self.objectArray, Self.currentIndex_BasicArrayList, numSize)
        Self.currentIndex_BasicArrayList :+ numSize
        Return (numSize <> 0)
    End Method
    

    Method ensureCapacity(minSize:Int)
        Local oldCapacity:Int = Self.objectArray.Length
        If minSize > oldCapacity Then
            Local newCapacity:Int = ((oldCapacity * 3) Sar 1) + 1
            If newCapacity < minSize Then
                newCapacity = minSize
            End If
            Self.objectArray = Self.arrayUtil_BasicArrayList_t.copyOf(Self.objectArray, newCapacity)
        End If
    End Method
    

    Method trimToSize()
        Local oldCapacity:Int = Self.objectArray.Length
        If Self.currentIndex_BasicArrayList < oldCapacity Then
            Self.objectArray = Self.arrayUtil_BasicArrayList_t.copyOf(Self.objectArray, Self.currentIndex_BasicArrayList)
        End If
    End Method
    

    Method indexOf:Int(anyType:Object)
        If anyType = Null Then
            If 1 Then
                Local i:Int = 0
                #jl6
                While i < Self.currentIndex_BasicArrayList
                If Self.objectArray[i] = Null Then
                    Return i
                End If
                    i :+ 1
                Wend
            End If
        Else
            If 1 Then
                Local i:Int = 0
                #jl5
                While i < Self.currentIndex_BasicArrayList
                If anyType.equals(Self.objectArray[i]) Then
                    Return i
                End If
                    i :+ 1
                Wend
            End If
        End If
        Return -1
    End Method
    

    Method lastIndexOf:Int(anyType:Object)
        If anyType = Null Then
            If 1 Then
                Local i:Int = Self.currentIndex_BasicArrayList - 1
                #jl8
                While i >= 0
                If Self.objectArray[i] = Null Then
                    Return i
                End If
                    i :- 1
                Wend
            End If
        Else
            If 1 Then
                Local i:Int = Self.currentIndex_BasicArrayList - 1
                #jl7
                While i >= 0
                If anyType.equals(Self.objectArray[i]) Then
                    Return i
                End If
                    i :- 1
                Wend
            End If
        End If
        Return -1
    End Method
    

    Method get:Object(index:Int)
        If index >= Self.currentIndex_BasicArrayList Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(CommonLabels_S.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(BasicArrayList_S.jc().SIZE)
            stringBuffer.appendint(Self.currentIndex_BasicArrayList)
            Throw New IndexOutOfBoundsException.jinit_IndexOutOfBoundsException(stringBuffer.toString())
        End If
        Return Self.objectArray[index]
    End Method
    

    Method set:Object(index:Int, element:Object)
        If index >= Self.currentIndex_BasicArrayList Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(CommonLabels_S.getInstance().INDEX_LABEL)
            stringBuffer.appendint(index)
            stringBuffer.append(BasicArrayList_S.jc().SIZE)
            stringBuffer.appendint(Self.currentIndex_BasicArrayList)
            Throw New IndexOutOfBoundsException.jinit_IndexOutOfBoundsException(stringBuffer.toString())
        End If
        Local oldValue:Object = Self.objectArray[index]
        Self.objectArray[index] = element
        Return oldValue
    End Method
    

    Method clear()
        If 1 Then
            Local i:Int = 0
            #jl9
            While i < Self.currentIndex_BasicArrayList
            Self.objectArray[i] = Null
                i :+ 1
            Wend
        End If
        Self.currentIndex_BasicArrayList = 0
    End Method
    

    Method size:Int()
        Return Self.currentIndex_BasicArrayList
    End Method
    

    Method isEmpty:Int()
        Return (Self.currentIndex_BasicArrayList = 0)
    End Method
    

    Method contains:Int(anyType:Object)
        Return (Self.indexOf(anyType) >= 0)
    End Method
    

    Method toArray:Object[]()
        Return Self.arrayUtil_BasicArrayList_t.copyOf(Self.objectArray, Self.currentIndex_BasicArrayList)
    End Method
    

    Method toArrayType:Object[](objectArray:Object[])
        If objectArray.Length < Self.currentIndex_BasicArrayList Then
            Return Self.arrayUtil_BasicArrayList_t.copyOfType(Self.objectArray, Self.currentIndex_BasicArrayList, JR.className(objectArray))
        End If
        JSystem_S.arraycopy(Self.objectArray, 0, objectArray, 0, Self.currentIndex_BasicArrayList)
        If objectArray.Length > Self.currentIndex_BasicArrayList Then
            objectArray[Self.currentIndex_BasicArrayList] = Null
        End If
        Return objectArray
    End Method
    

    Method clone:Object()
        Local size:Int = Self.size()
        Local list:BasicArrayList = New BasicArrayListS.jinit_BasicArrayListS(size)
        Local anyType:Object
        If 1 Then
            Local index:Int = 0
            #jl10
            While index < size
            anyType = Self.objectArray[index]
            list.add(anyType)
                index :+ 1
            Wend
        End If
        Return list
    End Method
    

    Method toString:String()
        Local COMMA_SEP:String = CommonSeps_S.getInstance().COMMA_SEP
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local index:Int = 0
            #jl11
            While index < Self.currentIndex_BasicArrayList
            stringBuffer.append(Self.objectArray[index].toString())
            stringBuffer.append(COMMA_SEP)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type BasicArrayList_S
    Global jinst:BasicArrayList_S
    Field SIZE:String

    Function jc:BasicArrayList_S()
        If jinst = Null Then
            jinst = New BasicArrayList_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SIZE = ", Size: "
    End Method
End Type

