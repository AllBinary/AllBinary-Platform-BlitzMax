' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
' juses JPanel GridLayout GroupLayout JShort Dimension LayoutStyle

Type ActionScriptItemJPanel Extends JPanel
    Field childActionScriptConditionJPanel_ActionScriptItemJPanel:JPanel
    Field newActionScriptConditionJPanel_ActionScriptItemJPanel:JPanel
    Field newActionScriptInputJPanel_ActionScriptItemJPanel:JPanel
    Field removeJPanel_ActionScriptItemJPanel:JPanel
    Field scriptItemJPanel_ActionScriptItemJPanel:JPanel
    

    Method jinit_ActionScriptItemJPanel:ActionScriptItemJPanel()
        Self.jinit_JPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method getNewActionScriptInputJPanel:JPanel()
        Return Self.newActionScriptInputJPanel_ActionScriptItemJPanel
    End Method
    

    Method setNewActionScriptInputJPanel(newActionScriptInputJPanel:JPanel)
        Self.newActionScriptInputJPanel_ActionScriptItemJPanel = newActionScriptInputJPanel
    End Method
    

    Method getRemoveJPanel:JPanel()
        Return Self.removeJPanel_ActionScriptItemJPanel
    End Method
    

    Method setRemoveJPanel(removeJPanel:JPanel)
        Self.removeJPanel_ActionScriptItemJPanel = removeJPanel
    End Method
    

    Method getScriptItemJPanel:JPanel()
        Return Self.scriptItemJPanel_ActionScriptItemJPanel
    End Method
    

    Method setScriptItemJPanel(scriptItemJPanel:JPanel)
        Self.scriptItemJPanel_ActionScriptItemJPanel = scriptItemJPanel
    End Method
    

    Method getNewActionScriptConditionJPanel:JPanel()
        Return Self.newActionScriptConditionJPanel_ActionScriptItemJPanel
    End Method
    

    Method setNewActionScriptConditionJPanel(newActionScriptConditionJPanel:JPanel)
        Self.newActionScriptConditionJPanel_ActionScriptItemJPanel = newActionScriptConditionJPanel
    End Method
    

    Method getChildActionScriptConditionJPanel:JPanel()
        Return Self.childActionScriptConditionJPanel_ActionScriptItemJPanel
    End Method
    

    Method setChildActionScriptConditionJPanel(childActionScriptConditionJPanel:JPanel)
        Self.childActionScriptConditionJPanel_ActionScriptItemJPanel = childActionScriptConditionJPanel
    End Method
    

    Method initComponents()
        Self.newActionScriptInputJPanel_ActionScriptItemJPanel = New JPanel.jinit_JPanel()
        Self.childActionScriptConditionJPanel_ActionScriptItemJPanel = New JPanel.jinit_JPanel()
        Self.newActionScriptConditionJPanel_ActionScriptItemJPanel = New JPanel.jinit_JPanel()
        Self.scriptItemJPanel_ActionScriptItemJPanel = New JPanel.jinit_JPanel()
        Self.removeJPanel_ActionScriptItemJPanel = New JPanel.jinit_JPanel()
        Self.newActionScriptInputJPanel_ActionScriptItemJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Local childActionScriptConditionJPanelLayout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self.childActionScriptConditionJPanel_ActionScriptItemJPanel)
        Self.childActionScriptConditionJPanel_ActionScriptItemJPanel.setLayout(childActionScriptConditionJPanelLayout)
        childActionScriptConditionJPanelLayout.setHorizontalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 229, JShort_S.jc().MAX_VALUE))
        childActionScriptConditionJPanelLayout.setVerticalGroup(childActionScriptConditionJPanelLayout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGap(0, 8, JShort_S.jc().MAX_VALUE))
        Self.newActionScriptConditionJPanel_ActionScriptItemJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.scriptItemJPanel_ActionScriptItemJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 1))
        Self.removeJPanel_ActionScriptItemJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 1))
        Self.removeJPanel_ActionScriptItemJPanel.setMinimumSize(New Dimension.jinit_Dimension(30, 20))
        Local layout:GroupLayout = New GroupLayout.jinit_GroupLayout(Self)
        Self.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(Self.scriptItemJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 167, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.removeJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 56, JShort_S.jc().MAX_VALUE)).addComponent(Self.newActionScriptInputJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 229, JShort_S.jc().MAX_VALUE).addComponent(Self.newActionScriptConditionJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 229, JShort_S.jc().MAX_VALUE).addComponent(Self.childActionScriptConditionJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, JShort_S.jc().MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_S.jc().Alignment.LEADING).addComponent(Self.scriptItemJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().DEFAULT_SIZE, 31, JShort_S.jc().MAX_VALUE).addComponent(Self.removeJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().Alignment.TRAILING, GroupLayout_S.jc().DEFAULT_SIZE, 31, JShort_S.jc().MAX_VALUE)).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.childActionScriptConditionJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().PREFERRED_SIZE, GroupLayout_S.jc().DEFAULT_SIZE, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.newActionScriptConditionJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 28, GroupLayout_S.jc().PREFERRED_SIZE).addPreferredGap(LayoutStyle_S.jc().ComponentPlacement.RELATED).addComponent(Self.newActionScriptInputJPanel_ActionScriptItemJPanel, GroupLayout_S.jc().PREFERRED_SIZE, 30, GroupLayout_S.jc().PREFERRED_SIZE)))
    End Method
End Type

Type ActionScriptItemJPanel_S
    Global jinst:ActionScriptItemJPanel_S

    Function jc:ActionScriptItemJPanel_S()
        If jinst = Null Then
            jinst = New ActionScriptItemJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

