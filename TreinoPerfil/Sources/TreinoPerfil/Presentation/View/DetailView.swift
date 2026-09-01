//
//  DetailView.swift
//  TreinoPerfil
//
//  Created by Jonathas Moraes on 01/09/26.
//

import SwiftUI

public struct DetailView: View {
    
    public init() {}

    public var body: some View {

        HStack(spacing: 16) {

            ZStack(alignment: .bottomTrailing) {

                Image(systemName: "person.fill")
                    .font(.system(size: 38))
                    .foregroundColor(.white)
                    .frame(
                        width: 72,
                        height: 72
                    )
                    .background(
                        LinearGradient(
                            gradient: Gradient(
                                colors: [
                                    .blue,
                                    .red
                                ]
                            ),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(Circle())

                Button(action: {
                    // Alterar foto
                }) {
                    Image(systemName: "camera.fill")
                        .font(.system(size: 13))
                        .foregroundColor(.white)
                        .frame(
                            width: 28,
                            height: 28
                        )
                        .background(.blue)
                        .clipShape(Circle())
                }
                .offset(
                    x: 3,
                    y: 3
                )
            }

            VStack(
                alignment: .leading,
                spacing: 6
            ) {

                Text("João Silva")
                    .font(
                        .system(
                            size: 20,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.black)

                Text("85 kg  •  1,78 m  •  24 anos")
                    .font(
                        .system(
                            size: 14
                        )
                    )
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.gray)
        }
        .padding(18)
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
