; ==============================
; MOS Structure with Oxide Sweep
; ==============================
(define oxide_thickness 0.02) ; <-- Parameter to sweep (e.g., 0.02, 0.04, 0.06, 0.08)
; -----------------------------
; Geometry Definition
; -----------------------------
(sdegeo:create-rectangle (position 0 0 0) (position 3 1 0) "Silicon" "region_1")
; SiO2 Layer (variable thickness)
(sdegeo:create-rectangle (position 1 0 0)
                         (position 2 (- 0 oxide_thickness) 0)
"SiO2" "region_2")
; Gate polysilicon just below oxide
(sdegeo:create-rectangle (position 1 (- 0 oxide_thickness) 0)
                         (position 2 (- 0 oxide_thickness 0.03) 0)
"GatePolySilicon" "region_3")
; -----------------------------
; Contacts
; -----------------------------
(sdegeo:define-contact-set "gate" 4 (color:rgb 1 0 0) "##")
(sdegeo:set-current-contact-set "gate")
(sdegeo:define-contact-set "source" 4 (color:rgb 1 0 1) "||")
(sdegeo:set-current-contact-set "source")
(sdegeo:define-contact-set "drain" 4 (color:rgb 1 0 1) "==")
(sdegeo:set-current-contact-set "drain")
(sdegeo:define-contact-set "body" 4 (color:rgb 1 1 0) "//")
(sdegeo:set-current-contact-set "body")
(sdegeo:define-2d-contact (list (car (find-edge-id (position 0.5 0 0)))) "source")
(sdegeo:define-2d-contact (list (car (find-edge-id (position 1.5 (- 0 oxide_thickness 
0.03) 0)))) "gate")
(sdegeo:define-2d-contact (list (car (find-edge-id (position 2.5 0 0)))) "drain")
(sdegeo:define-2d-contact (list (car (find-edge-id (position 1.5 1 0)))) "body")
; -----------------------------
; Reference Evaluation Windows
; -----------------------------
(sdedr:define-refeval-window "RefEvalWin_1" "Rectangle" (position 0 0 0) (position 1 
0.5 0))
(sdedr:define-refeval-window "RefEvalWin_2" "Rectangle" (position 1 0 0) (position 2 
0.5 0))
(sdedr:define-refeval-window "RefEvalWin_3" "Rectangle" (position 2 0 0) (position 3 
0.5 0))
(sdedr:define-refeval-window "RefEvalWin_4" "Rectangle" (position 0 0.5 0) (position 
3 1 0))
; -----------------------------
; Doping Profiles
; -----------------------------
(sdedr:define-constant-profile "ConstantProfileDefinition_1" 
"ArsenicActiveConcentration" 1e19)
(sdedr:define-constant-profile-placement "ConstantProfilePlacement_1" 
"ConstantProfileDefinition_1" "RefEvalWin_1")
(sdedr:define-constant-profile "ConstantProfileDefinition_2" 
"BoronActiveConcentration" 1e16)
(sdedr:define-constant-profile-placement "ConstantProfilePlacement_2" 
"ConstantProfileDefinition_2" "RefEvalWin_2")
(sdedr:define-constant-profile "ConstantProfileDefinition_3" 
"ArsenicActiveConcentration" 1e19)
(sdedr:define-constant-profile-placement "ConstantProfilePlacement_3" 
"ConstantProfileDefinition_3" "RefEvalWin_3")
(sdedr:define-constant-profile "ConstantProfileDefinition_4" 
"BoronActiveConcentration" 1e16)
(sdedr:define-constant-profile-placement "ConstantProfilePlacement_4" 
"ConstantProfileDefinition_4" "RefEvalWin_4")
; -----------------------------
; Mesh Refinement
; -----------------------------
(sdedr:define-refinement-size "RefinementDefinition_1" 0.05 0.04 0.05 0.04)
(sdedr:define-refinement-placement "RefinementPlacement_1" "RefinementDefinition_1" 
"RefEvalWin_1")
(sdedr:define-refinement-size "RefinementDefinition_2" 0.03 0.04 0.03 0.03)
(sdedr:define-refinement-placement "RefinementPlacement_2" "RefinementDefinition_2" 
"RefEvalWin_2")
(sdedr:define-refinement-size "RefinementDefinition_3" 0.05 0.04 0.05 0.04)
(sdedr:define-refinement-placement "RefinementPlacement_3" "RefinementDefinition_3" 
"RefEvalWin_3")
(sdedr:define-refinement-size "RefinementDefinition_4" 0.03 0.04 0.03 0.03)
(sdedr:define-refinement-placement "RefinementPlacement_4" "RefinementDefinition_4" 
"RefEvalWin_4")
; -----------------------------
; Meshing Command
; -----------------------------
(sde:set-meshing-command "snmesh -a -c boxmethod")
(sdedr:append-cmd-file "n@node@_")
(sde:build-mesh "snmesh" "-a -c boxmethod" "n@node@")