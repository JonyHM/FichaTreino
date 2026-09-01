//
//  WorkoutRow.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 30/08/26.
//

import SwiftUI

struct WorkoutRow: View {

    let workout: Workout
    let showEdit: Bool

    var body: some View {

        HStack {

            VStack(
                alignment: .leading,
                spacing: 5
            ) {

                Text(workout.name)
                    .font(
                        .system(
                            size: 16,
                            weight: .semibold
                        )
                    )
                    .foregroundColor(.black)

                Text(workout.date)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }

            Spacer()

            if showEdit {

                Button(action: {
                    // Editar treino
                }) {

                    Text("Editar")
                        .font(
                            .system(
                                size: 14,
                                weight: .medium
                            )
                        )
                        .foregroundColor(ColorTheme.primary.color)
                        .padding(
                            .horizontal,
                            14
                        )
                        .padding(
                            .vertical,
                            7
                        )
                        .overlay(
                            RoundedRectangle(
                                cornerRadius: 12
                            )
                            .stroke(
                                ColorTheme.primary.color,
                                lineWidth: 1
                            )
                        )
                }
            }

            Image(systemName: "chevron.right")
                .font(.system(size: 13))
                .foregroundColor(.gray)
                .padding(.leading, 6)
        }
        .padding(
            .horizontal,
            18
        )
        .padding(
            .vertical,
            15
        )
    }
}
