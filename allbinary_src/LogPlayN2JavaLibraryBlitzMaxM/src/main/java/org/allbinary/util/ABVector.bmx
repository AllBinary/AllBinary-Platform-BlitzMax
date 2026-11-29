' Generated Code Do Not Modify
' package org.allbinary.util
' juses Vector

Type ABVector Extends Vector

    Method jinit_ABVector:ABVector()
        Self.jinit_Vector()
        Return Self
    End Method
    

    Method ensureCapacity(minCapacity:Int)
        Super.ensureCapacity(minCapacity)
    End Method
    

    Method capacity:Int()
        Return Super.capacity()
    End Method
    

    Method size:Int()
        Return Super.size()
    End Method
    

    Method isEmpty:Int()
        Return Super.isEmpty()
    End Method
    

    Method contains:Int(obj:Object)
        Return Super.contains(obj)
    End Method
    

    Method indexOf:Int(obj:Object)
        Return Super.indexOf(obj)
    End Method
    

    Method lastIndexOf:Int(obj:Object)
        Return Super.lastIndexOf(obj)
    End Method
    

    Method elementAt:Object(index:Int)
        Return Super.elementAt(index)
    End Method
    

    Method firstElement:Object()
        Return Super.firstElement()
    End Method
    

    Method lastElement:Object()
        Return Super.lastElement()
    End Method
    

    Method setElementAt(obj:Object, index:Int)
        Super.setElementAt(obj, index)
    End Method
    

    Method removeElementAt(index:Int)
        Super.removeElementAt(index)
    End Method
    

    Method addElement(obj:Object)
        Super.addElement(obj)
    End Method
    

    Method insertElementAt(obj:Object, index:Int)
        Super.insertElementAt(obj, index)
    End Method
    

    Method removeElement:Int(obj:Object)
        Return Super.removeElement(obj)
    End Method
    

    Method removeAllElements()
        Super.removeAllElements()
    End Method
    

    Method clone:Object()
        Return Super.clone()
    End Method
    

    Method toArray:Object[]()
        Return Super.toArray()
    End Method
    

    Method set:Object(index:Int, element:Object)
        Return Super.set(index, element)
    End Method
    

    Method add:Int(element:Object)
        Return Super.add(element)
    End Method
    

    Method remove:Int(obj:Object)
        Return Super.remove(obj)
    End Method
    

    Method add(index:Int, element:Object)
        Super.add(index, element)
    End Method
    

    Method remove:Object(index:Int)
        Return Super.remove(index)
    End Method
    

    Method clear()
        Super.clear()
    End Method
    

    Method equals:Int(obj:Object)
        Return Super.equals(obj)
    End Method
    

    Method jhashCode:Int()
        Return Super.jhashCode()
    End Method
    

    Method toString:String()
        Return Super.toString()
    End Method
    

    Method removeRange(fromIndex:Int, toIndex:Int)
        Super.removeRange(fromIndex, toIndex)
    End Method
End Type

Type ABVector_S
    Global jinst:ABVector_S

    Function jc:ABVector_S()
        If jinst = Null Then
            jinst = New ABVector_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

