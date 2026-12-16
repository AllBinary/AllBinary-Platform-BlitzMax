' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses JInteger SmallIntegerSingletonFactory

Type NumberInSameGroupSequence Extends JObject
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_ONE:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_TWO:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_THREE:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_SIX:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE_NINE:JInteger
    Field NUMBER_ON_SAME_TEAM_SEQUENCE:JInteger[]
    

    Method jinit_NumberInSameGroupSequence:NumberInSameGroupSequence()
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(100))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(101))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(102))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(103))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(104))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(105))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(106))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(107))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(108))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(109))
        Self.NUMBER_ON_SAME_TEAM_SEQUENCE = [JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT), JInteger(Self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE)]
        Return Self
    End Method
End Type

Type NumberInSameGroupSequence_S
    Global jinst:NumberInSameGroupSequence_S

    Function jc:NumberInSameGroupSequence_S()
        If jinst = Null Then
            jinst = New NumberInSameGroupSequence_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:NumberInSameGroupSequence()
        Return New NumberInSameGroupSequence.jinit_NumberInSameGroupSequence()
    End Function
End Type

