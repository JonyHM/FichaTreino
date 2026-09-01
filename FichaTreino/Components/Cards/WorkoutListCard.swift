//
//  WorkoutListCard.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 30/08/26.
//

import SwiftUI

struct WorkoutListCard: View {

    let workouts: [Workout]

    var body: some View {

        VStack(spacing: 0) {

            HStack {

                Text("TREINOS")
                    .font(
                        .system(
                            size: 14,
                            weight: .bold
                        )
                    )
                    .foregroundColor(ColorTheme.primary.color)

                Spacer()

                Button(action: {
                    // Criar novo treino
                }) {

                    Image(systemName: "plus")
                        .font(
                            .system(
                                size: 18,
                                weight: .semibold
                            )
                        )
                        .foregroundColor(ColorTheme.primary.color)
                }
            }
            .padding(18)

            Divider()

            ForEach(
                workouts.indices,
                id: \.self
            ) { index in

                WorkoutRow(
                    workout: workouts[index],
                    showEdit: index == 0
                )

                if index < workouts.count - 1 {
                    Divider()
                        .padding(.leading, 18)
                }
            }
        }
        .background(Color.white)
        .cornerRadius(22)
        .shadow(
            color: Color.black.opacity(0.05),
            radius: 8,
            x: 0,
            y: 3
        )
    }
}
