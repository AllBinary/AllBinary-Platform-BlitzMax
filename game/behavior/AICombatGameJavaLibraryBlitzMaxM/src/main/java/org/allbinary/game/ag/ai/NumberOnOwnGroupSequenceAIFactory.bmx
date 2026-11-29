' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses LogUtil NumberInSameGroupSequence JInteger BasicArrayListD BasicArrayList StringMaker CommonStrings Exception NumberOnOwnGroupSequenceAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput

Type NumberOnOwnGroupSequenceAIFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NumberOnOwnGroupSequenceAIFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_NumberOnOwnGroupSequenceAIFactory:NumberOnOwnGroupSequenceAIFactory()
        Self.jfields_NumberOnOwnGroupSequenceAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, artificialIntelligenceInterface_l:ArtificialIntelligenceInterface[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Local integerArray:JInteger[] = NumberInSameGroupSequence_S.getInstance().NUMBER_ON_SAME_TEAM_SEQUENCE
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < integerArray.Length
            Local integerCanBeNull:Object = hashtable.get(integerArray[index])
            If integerCanBeNull = Null Then
                Exit jl1
            End If
            list.add(integerCanBeNull)
                index :+ 1
            Wend
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Total AI Properties: ")
        stringBuffer.appendint(list.size())
        stringBuffer.append(" == Total AI: ")
        stringBuffer.appendint(artificialIntelligenceInterface_l.Length)
        stringBuffer.append(" + 1")
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.GET_INSTANCE)
        If (artificialIntelligenceInterface_l.Length - 1) > list.size() Then
            Throw New Exception.jinit_Exception("Not enough AI properties.")
        End If
        If (artificialIntelligenceInterface_l.Length - 1) < list.size() Then
            Throw New Exception.jinit_Exception("Too Many AI properties.")
        End If
        Local numberOnSameTeam:JInteger[] = New JInteger[list.size()]
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < numberOnSameTeam.Length
            numberOnSameTeam[index] = JInteger(list.objectArray[index])
                index :+ 1
            Wend
        End If
        Return New NumberOnOwnGroupSequenceAI.jinit_NumberOnOwnGroupSequenceAI(numberOnSameTeam, artificialIntelligenceInterface_l, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type NumberOnOwnGroupSequenceAIFactory_S
    Global jinst:NumberOnOwnGroupSequenceAIFactory_S

    Function jc:NumberOnOwnGroupSequenceAIFactory_S()
        If jinst = Null Then
            jinst = New NumberOnOwnGroupSequenceAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

