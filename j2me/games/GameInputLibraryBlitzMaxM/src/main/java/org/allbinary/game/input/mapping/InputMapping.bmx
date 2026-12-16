' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping
' juses LogUtil CommonStrings StdUtil ABHashtable BasicArrayListD BasicArrayList InputToGameKeyMapping StringMaker StringUtil CommonLabels Input Exception

Type InputMapping Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field hashtable_InputMapping_t:ABHashtable
    Field mappedList_InputMapping:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputMapping()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.hashtable_InputMapping_t = StdUtil_S.getInstance().createHashtable()
        Self.mappedList_InputMapping = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_InputMapping:InputMapping()
        Self.jfields_InputMapping()
        Return Self
    End Method
    

    Method getTotalMapped:Int()
        Return Self.hashtable_InputMapping_t.size()
    End Method
    

    Method isDefaultNew:Int()
        Return False
    End Method
    

    Method getDefault:InputToGameKeyMapping()
        Return InputToGameKeyMapping_S.getNullInstance()
    End Method
    

    Method removeAll()
        Self.hashtable_InputMapping_t.clear()
        Self.mappedList_InputMapping.clear()
    End Method
    

    Method remove(input_l:Input, mappedToInput:Input)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        stringBuffer.append(CommonLabels_S.getInstance().START_LABEL)
        stringBuffer.append(stringUtil_l.toString(input_l))
        stringBuffer.append(" == ")
        stringBuffer.append(stringUtil_l.toString(mappedToInput))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "InputMapping::remove")
        Local list:BasicArrayList = Self.getMappedInput(input_l)
        If list.contains(mappedToInput) Then
            list.remove(mappedToInput)
            Self.mappedList_InputMapping.remove(mappedToInput)
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("Removed: ")
            stringBuffer.append(stringUtil_l.toString(input_l))
            stringBuffer.append(" == ")
            stringBuffer.append(stringUtil_l.toString(mappedToInput))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "InputMapping::remove")
        Else
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("Not Deleted: ")
            stringBuffer.append(stringUtil_l.toString(input_l))
            stringBuffer.append(" == ")
            stringBuffer.append(stringUtil_l.toString(mappedToInput))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "InputMapping::remove")
        End If
    End Method
    

    Method addMapping(jerased_inputToGameKeyMapping_l:Object)
        Local inputToGameKeyMapping_l:InputToGameKeyMapping = InputToGameKeyMapping(jerased_inputToGameKeyMapping_l)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method add(input_l:Input, mappedToInput:Input)
        Local list:BasicArrayList = Self.getMappedInput(input_l)
        If (Not list.contains(mappedToInput)) Then
            list.add(mappedToInput)
            Self.mappedList_InputMapping.add(mappedToInput)
        End If
    End Method
    

    Method isMapped:Int(input_l:Input)
        Return Self.mappedList_InputMapping.contains(input_l)
    End Method
    

    Method getMappedInput:BasicArrayList(id:Input)
        Local mappingInputCanBeNullList:Object = Self.hashtable_InputMapping_t.get(id)
        If mappingInputCanBeNullList = Null Then
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Self.hashtable_InputMapping_t.put(id, list)
            Return list
        End If
        Return BasicArrayList(mappingInputCanBeNullList)
    End Method
    

    Method getHashtable:ABHashtable()
        Return Self.hashtable_InputMapping_t
    End Method
End Type

Type InputMapping_S
    Global jinst:InputMapping_S

    Function jc:InputMapping_S()
        If jinst = Null Then
            jinst = New InputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

