' Generated Code Do Not Modify
' package org.allbinary.game.ai.path
' juses GeographicMapCellHistory BasicArrayList GeographicMapCellPathHistoryInfo BasicDirectionAIHelper AngleInfo Exception GeographicMapCellPosition GeographicMapDirectionUtil Direction DirectionFactory AllBinaryLayerManager

Type BasicAIProcessor Extends JObject
    Field name_BasicAIProcessor:String
    Field geographicMapCellHistory_BasicAIProcessor_t:GeographicMapCellHistory
    Field geographicMapCellPositionBasicArrayList_BasicAIProcessor:BasicArrayList
    Field geographicMapCellPathHistoryInfo_BasicAIProcessor_t:GeographicMapCellPathHistoryInfo
    Field basicAI_BasicAIProcessor:BasicDirectionAIHelper
    Field geographicMapDirectionUtil_BasicAIProcessor_t:GeographicMapDirectionUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicAIProcessor()
        Self.geographicMapDirectionUtil_BasicAIProcessor_t = GeographicMapDirectionUtil_S.getInstance()
    End Method
    

    Method jinit_BasicAIProcessor:BasicAIProcessor(name:String, geographicMapCellHistory_l:GeographicMapCellHistory, geographicMapCellPathHistoryInfo_l:GeographicMapCellPathHistoryInfo, chosenPathList:BasicArrayList, angleInfo_l:AngleInfo, seed:Int)
        Self.jfields_BasicAIProcessor()
        Self.name_BasicAIProcessor = name
        Self.geographicMapCellHistory_BasicAIProcessor_t = geographicMapCellHistory_l
        Self.geographicMapCellPositionBasicArrayList_BasicAIProcessor = chosenPathList
        Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t = geographicMapCellPathHistoryInfo_l
        Self.setName(name)
        Self.setNewPath(geographicMapCellHistory_l, chosenPathList)
        Self.basicAI_BasicAIProcessor = New BasicDirectionAIHelper.jinit_BasicDirectionAIHelper(Self.getName(), angleInfo_l)
        Return Self
    End Method
    

    Method setNewPath(geographicMapCellHistory_l:GeographicMapCellHistory, chosenPathList:BasicArrayList)
        Self.setGeographicMapCellHistory(geographicMapCellHistory_l)
        Self.geographicMapCellPositionBasicArrayList_BasicAIProcessor = chosenPathList
        Self.init()
    End Method
    

    Method init()
        Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t = New GeographicMapCellPathHistoryInfo.jinit_GeographicMapCellPathHistoryInfo()
        Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t.setPreviousOnPathGeographicMapCellPosition(GeographicMapCellPosition(Self.geographicMapCellPositionBasicArrayList_BasicAIProcessor.get(Self.geographicMapCellPositionBasicArrayList_BasicAIProcessor.size() - 1)))
        Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t.setNextOnPathGeographicMapCellPosition(GeographicMapCellPosition(Self.geographicMapCellPositionBasicArrayList_BasicAIProcessor.get(Self.geographicMapCellPositionBasicArrayList_BasicAIProcessor.size() - 1)))
        Self.update()
    End Method
    

    Method goTowardNextChosenOnPathPosition:Int(currentGeographicMapCellPosition:GeographicMapCellPosition)
        Local keyDirection:Int = -1
        Local goToGeographicMapCellPosition:GeographicMapCellPosition = Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t.getNextChosenOnPathGeographicMapCellPosition()
        Local geographicMapDirectionData:Direction = Self.geographicMapDirectionUtil_BasicAIProcessor_t.getDirectionFromCellPositionToAdjacentCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        If geographicMapDirectionData = DirectionFactory_S.getInstance().NOT_BORDERED_WITH Then
            geographicMapDirectionData = Self.geographicMapDirectionUtil_BasicAIProcessor_t.getDirectionFromCellPositionToCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        End If
        keyDirection = Self.basicAI_BasicAIProcessor.getAIKeyPressedFromDirection(geographicMapDirectionData)
        Return keyDirection
    End Method
    

    Method update()
        Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t.setNextUnvisitedOnPathGeographicMapCellPosition(Self.getGeographicMapCellHistory().getFirstUnvisited())
        Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t.setNextChosenOnPathGeographicMapCellPosition(Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t.getNextUnvisitedOnPathGeographicMapCellPosition())
    End Method
    

    Method processAI:Int(myManager:AllBinaryLayerManager, currentGeographicMapCellPosition:GeographicMapCellPosition)
        Local keyDirection:Int = -1
        If Self.geographicMapCellPositionBasicArrayList_BasicAIProcessor.contains(currentGeographicMapCellPosition) Then
            Self.update()
            keyDirection = Self.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
            Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t.setPreviousOnPathGeographicMapCellPosition(currentGeographicMapCellPosition)
        Else
            keyDirection = Self.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition)
        End If
        Return keyDirection
    End Method
    

    Method getName:String()
        Return Self.name_BasicAIProcessor
    End Method
    

    Method setName(name:String)
        Self.name_BasicAIProcessor = name
    End Method
    

    Method getGeographicMapCellPathHistoryInfo:GeographicMapCellPathHistoryInfo()
        Return Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t
    End Method
    

    Method setGeographicMapCellPathHistoryInfo(geographicMapCellPathHistoryInfo_l:GeographicMapCellPathHistoryInfo)
        Self.geographicMapCellPathHistoryInfo_BasicAIProcessor_t = geographicMapCellPathHistoryInfo_l
    End Method
    

    Method getGeographicMapCellHistory:GeographicMapCellHistory()
        Return Self.geographicMapCellHistory_BasicAIProcessor_t
    End Method
    

    Method setGeographicMapCellHistory(geographicMapCellHistory_l:GeographicMapCellHistory)
        Self.geographicMapCellHistory_BasicAIProcessor_t = geographicMapCellHistory_l
    End Method
End Type

Type BasicAIProcessor_S
    Global jinst:BasicAIProcessor_S

    Function jc:BasicAIProcessor_S()
        If jinst = Null Then
            jinst = New BasicAIProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

