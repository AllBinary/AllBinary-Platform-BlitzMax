' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses BasicPersitance HashtableUtil RecordStore NullRecordFilter NullRecordComparator RecordEnumeration ABHashtable StringMaker SmallIntegerSingletonFactory StdUtil AbeClientInformationInterface Exception PreLogUtil StringUtil Input BasicArrayList

Type InputPersistance Extends BasicPersitance
    Field hashtableUtil_InputPersistance_t:HashtableUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputPersistance()
        Self.hashtableUtil_InputPersistance_t = HashtableUtil_S.getInstance()
    End Method
    

    Method jinit_InputPersistance:InputPersistance(name:String)
        Self.jinit_BasicPersitance(name)
        Self.jfields_InputPersistance()
        Return Self
    End Method
    

    Method loadAll(abeClientInformation:AbeClientInformationInterface)
        Local recordStore_l:RecordStore = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
        Local recordEnum:RecordEnumeration = recordStore_l.enumerateRecords(NullRecordFilter_S.jc().NULL_RECORD_FILTER, NullRecordComparator_S.jc().NULL_RECORD_COMPARATOR, True)
        Local hashtable:ABHashtable
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local id:Int = 0
        #jl1
        While recordEnum.hasNextElement()
            id = recordEnum.nextRecordId()
            stringBuffer.delete_(0, stringBuffer.length())
            Self.logUtil_t.putF(stringBuffer.append(Self.persistanceStrings_t.LOADING_ID).appendint(id).toString(), Self, Self.persistanceStrings_t.LOAD_ALL)
            hashtable = StdUtil_S.getInstance().createHashtable()
            Self.valueList.add(hashtable)
            Self.idList.add(smallIntegerSingletonFactory_l.getAt(id))
        Wend
        recordStore_l.closeRecordStore()
    End Method
    

    Method save(abeClientInformation:AbeClientInformationInterface, hashtable:ABHashtable)
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.persistanceStrings_t.NOT_SAVING).append(StringUtil_S.getInstance().toString(hashtable)).toString(), Self, Self.commonStrings_t.SAVE)
        Local recordStore_l:RecordStore = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
        Local gameActionInput:Input
        Local list:BasicArrayList
        Local input_l:Input
        Local inputObjectArray:Object[] = Self.hashtableUtil_InputPersistance_t.getKeysAsArray(hashtable)
        Local size:Int = inputObjectArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            gameActionInput = Input(inputObjectArray[index])
            list = BasicArrayList(hashtable.get(inputObjectArray[index]))
            If 1 Then
                Local index2:Int = 0
                #jl3
                While index2 < list.size()
                input_l = Input(list.get(index2))
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        recordStore_l.closeRecordStore()
    End Method
End Type

Type InputPersistance_S
    Global jinst:InputPersistance_S

    Function jc:InputPersistance_S()
        If jinst = Null Then
            jinst = New InputPersistance_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

